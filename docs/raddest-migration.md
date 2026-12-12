# Raddest DNS and Bull Run migration

Updated December 12, 2026. Complete: all seven sibling roots under `Personal.Workload.Raddest.RG` are deployed (including `raddest.ca/bull-run` and `kriegsspiel.raddest.ca`), the moved zone and apex/website records are adopted, and the emptied `CACN-Raddest-DNS-RG` was deleted on 2026-12-12. The Entra verification record has a lifecycle independent of the website.

## [x] Inventory the live zone

Azure hosts `raddest.ca` in `CACN-Raddest-DNS-RG`. The zone has no tags and contains its generated NS and SOA sets and a single apex TXT value, `MS=ms36631124`, with a 3600-second TTL. The apex has no A or AAAA record. Namecheap already delegates to Azure's four `ns*-01.azure-dns.*` servers. Recheck these facts immediately before the move.

The read-only inventory preceded the single-group decision and found both earlier destination groups absent. Verify that `Personal.Workload.Raddest.RG` is absent before its creation plan. Azure reported no locks in the source group and no direct role assignments on the zone or apex TXT. The `personalraddestwebsite` account name was available, Personal-AKS has the Blob CSI driver enabled, and Traefik uses a Standard IPv4 public IP.

An isolated OpenTofu plan against the original group returned `2 to import, 0 to add, 0 to change, 0 to destroy`. The separate apex alias rehearsal selected the live Traefik IP resource and proposed only one record addition. These read-only rehearsals used equivalent declarations from the earlier layout, with the original group substituted and an empty local backend. They did not move resources or establish destination state. The consolidated roots need their own reviewed plans, and DNS adoption must use the actual post-move IDs.

## [x] Prepare the consolidated source

The [Raddest group tree](../sub/aafc/rg/Personal.Workload.Raddest.RG/) has seven independent roots.

| Root | Owns |
| --- | --- |
| [resource_group](../sub/aafc/rg/Personal.Workload.Raddest.RG/resource_group/) | The single destination resource group. All component roots look it up. |
| [dns](../sub/aafc/rg/Personal.Workload.Raddest.RG/dns/) | Adoption of the moved zone and its apex TXT set, both with destroy protection. |
| [website_dns](../sub/aafc/rg/Personal.Workload.Raddest.RG/website_dns/) | The new apex A alias to Traefik's Azure public IP. |
| [storage_account](../sub/aafc/rg/Personal.Workload.Raddest.RG/storage_account/) | The storage account and private `webcontent` container. |
| [storage_account_content](../sub/aafc/rg/Personal.Workload.Raddest.RG/storage_account_content/) | Uploads the local Kriegsspiel build into the private container. |
| [kubernetes](../sub/aafc/rg/Personal.Workload.Raddest.RG/kubernetes/) | NGINX and its read-only Blob CSI mount, serving the exact `/bull-run` path. |
| [certificate](../sub/aafc/rg/Personal.Workload.Raddest.RG/certificate/) | The ACME Issuer, certificate request through Ingress, and host-specific routes. |

Each backend uses `personalcorestatefile/statefiles` with key `resource-groups/Personal.Workload.Raddest.RG/<root>.tfstate`. Separating `dns` from `website_dns` preserves the existing records during adoption before adding the website alias.

The six roots in the original consolidated layout passed recursive reflow and `tofu validate`. The later content split adds a seventh root and keeps the existing storage account and container state in place.

## [x] Move and adopt the existing zone

**Completion notes (2026-12-12):** Applied `Personal.Workload.Raddest.RG/resource_group` and `dns` (2026-11-29 / 2026-12-03), moved `raddest.ca` into `Personal.Workload.Raddest.RG`, verified `CACN-Raddest-DNS-RG` had 0 remaining resources and 0 locks, and deleted `CACN-Raddest-DNS-RG` on 2026-12-12. Legacy `ca.raddest.iac` roots were left paused; if that repository is ever run again, replace its old `azurerm_dns_zone.main` and `azurerm_dns_txt_record.raddest-entra` blocks with `removed { lifecycle { destroy = false } }` blocks first.

1. Apply `Personal.Workload.Raddest.RG/resource_group` once. This group will hold both the moved zone and the new storage account. Pause the legacy DNS, Entra TXT and Namecheap Terraform runs in `ca.raddest.iac`. Back up both legacy state blobs, `CACN-Raddest-DNS-RG dns.tfstate` and `CACN-Raddest-DNS-RG entra domain.tfstate`, from `terraformproddwvc87/statefiles`. Save the current zone ID, name servers, record sets and any access assignments scoped to the zone.
2. Call ARM `validateMoveResources` with the existing zone as the sole resource and `Personal.Workload.Raddest.RG` as the target. Wait for HTTP 204, then move the zone with `az resource move --destination-group Personal.Workload.Raddest.RG --ids <source-zone-id>`. Azure moves the child record sets with the zone. [Azure resource move guidance](https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/move-resource-group-and-subscription)
3. Compare the Azure record sets and the public delegation with the saved values. Azure preserves assigned DNS name servers during a resource-group move. [Azure DNS move behavior](https://learn.microsoft.com/en-us/azure/dns/dns-faq#can-i-move-an-azure-dns-zone-between-resource-groups-or-between-subscriptions)
4. Review and apply the consolidated `dns` root's saved plan against the moved resources. Expect exactly two imports, zero additions, zero changes and zero destroys. Re-plan for no changes. Replace the old `azurerm_dns_zone.main` and `azurerm_dns_txt_record.raddest-entra` resource declarations in their respective legacy roots with `removed` blocks using `destroy = false`. Review those plans before applying the state-only changes. Keep the legacy writers paused through this handoff; removing state alone while retaining the old resource declarations would allow a later run to recreate the old zone.
5. Point the legacy Namecheap zone lookup to `Personal.Workload.Raddest.RG` explicitly if that root remains in use. Its plan should show the same name servers. Preserve the old resource-group root and backend until its remaining contents and retirement are reviewed separately.

## [x] Publish Bull Run

**Completion notes (2026-12-12):** All remaining roots (`storage_account`, `storage_account_content`, `kubernetes`, `website_dns`, `certificate`) are deployed (commits `912b50d`, `7834280`, `dd9d490`, including `kriegsspiel.raddest.ca` and BlobFuse v2 cache revalidation). Verified live `https://raddest.ca/bull-run` returns `HTTP/1.1 200 OK` on 2026-12-12.

Use the resource group already created for the zone. Apply `storage_account`, [upload the build](../sub/aafc/rg/Personal.Workload.Raddest.RG/storage_account_content/), then roll out `kubernetes`. Verify `/bull-run` and its linked review page through the ClusterIP Service.

To publish the route, apply `certificate` with the production ACME endpoint and publish the apex A alias through `website_dns`. The issuer needs public DNS and port 80 to complete HTTP-01. Verify trusted HTTPS with HTTP 200 and `text/html` for `/bull-run` and `/chunks/vision/centreville/review.html`, an HTTP redirect for `/bull-run`, HTTP 404 at `/`, and the original apex TXT and NS answers.
