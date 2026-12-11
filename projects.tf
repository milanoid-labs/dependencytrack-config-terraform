# Projects: what DependencyTrack tracks. Each holds the components of one SBOM and the
# findings against them.
#
# Only the project itself is managed here. SBOMs are data, not config: upload them in the
# UI (project → Components → Upload BOM) or with POST /api/v1/bom and an Automation key.
#
# Images our own CI builds are different: before pushing an image, CI uploads its SBOM
# (milanoid-labs/actions dependencytrack-sbom) and DT creates a project per release,
# "<image> <tag>", under a version-less parent named after the repo. Only the stable
# parents are managed here, so a release needs no tofu PR.

# Parent of the per-release projects (study-app-api <version>, study-app-web <version>)
# that devops-study-app's CI creates on each release. Version-less on purpose.
resource "dependencytrack_project" "devops_study_app" {
  name        = "devops-study-app"
  classifier  = "APPLICATION"
  description = "devops-study-app (milanoid-labs/devops-study-app); per-release projects are created by its CI"
}

# Parent of homelab-runner <date-sha>, the ARC runner image (.github/workflows/build-runner-image.yml).
resource "dependencytrack_project" "homelab_cluster" {
  name        = "homelab-cluster"
  classifier  = "APPLICATION"
  description = "homelab-cluster (milanoid-labs/homelab-cluster); per-build image projects are created by its CI"
}

# Parent of home-dashboard-api <version> and home-dashboard-web <version>.
resource "dependencytrack_project" "home_dashboard" {
  name        = "home-dashboard"
  classifier  = "APPLICATION"
  description = "home-dashboard (milanoid-labs/home-dashboard); per-release projects are created by its CI"
}

# Parent of kubevirt-scaleset <tag> (the scaler image) and homelab-runner-vm <tag> (the
# runner VM disk). The scaler child shares the parent's name; the parent has no version.
resource "dependencytrack_project" "kubevirt_scaleset" {
  name        = "kubevirt-scaleset"
  classifier  = "APPLICATION"
  description = "kubevirt-scaleset (milanoid-labs/kubevirt-scaleset); per-build image projects are created by its CI"
}
