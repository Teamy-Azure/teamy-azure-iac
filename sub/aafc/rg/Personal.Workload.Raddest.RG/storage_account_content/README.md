# Publish the Bull Run build

This root uploads files from the [local Kriegsspiel build directory](local.dist_directory.tf) into the existing private `personalraddestwebsite/webcontent` container. It preserves paths relative to `dist` and uploads the other files before `index.html`. File checksums let OpenTofu detect edits at the same path. Build Kriegsspiel before planning so the entry point exists and the file list is complete.

For the existing site, apply `storage_account` first. Its plan should forget only `azurerm_storage_blob.bull_run` and leave the old `bull-run.html` blob in Azure. Then apply this root and roll out `kubernetes` so NGINX serves the new build.

After rollout, verify `/bull-run` and follow its link to `/chunks/vision/centreville/review.html`. The old placeholder can be removed separately once the new page works.
