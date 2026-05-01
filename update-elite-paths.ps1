$srcDir = "d:\CHOLA ECO ENTERPRISES\yesyescabs\src"

$replacements = @{
    "assets/images/hero/trichy-airport-taxi-service.webp" = "assets/images/hero/yesyescabs-airport-taxi-service-trichy.webp"
    "assets/images/hero/trichy-rockfort-temple-taxi-service.webp" = "assets/images/hero/yesyescabs-rockfort-temple-tour-trichy.webp"
    "assets/images/hero/yes-yes-cabs-taxi-booking-service.webp" = "assets/images/hero/yesyescabs-taxi-booking-service-trichy.webp"
    "assets/images/vehicles/toyota-innova-crysta-cab-booking.webp" = "assets/images/vehicles/yesyescabs-toyota-innova-crysta-taxi.webp"
    "assets/images/vehicles/premium-sedan-taxi-car.webp" = "assets/images/vehicles/yesyescabs-premium-sedan-taxi-car.webp"
    "assets/images/vehicles/spacious-suv-taxi-service.webp" = "assets/images/vehicles/yesyescabs-spacious-suv-taxi-service.webp"
    "assets/images/vehicles/tempo-traveller-rental-trichy.webp" = "assets/images/vehicles/yesyescabs-tempo-traveller-rental-trichy.webp"
    "assets/images/packages/alangudi-guru-temple-tour.webp" = "assets/images/packages/alangudi-guru-temple-tour-from-trichy.webp"
    "assets/images/packages/kallanai-dam-trichy-sightseeing.webp" = "assets/images/packages/kallanai-dam-sightseeing-from-trichy.webp"
    "assets/images/packages/kanjanur-sukran-temple-navagraha.webp" = "assets/images/packages/kanjanur-sukran-temple-navagraha-from-trichy.webp"
    "assets/images/packages/kanyakumari-sightseeing-tour-package.webp" = "assets/images/packages/kanyakumari-sightseeing-tour-package-from-trichy.webp"
    "assets/images/packages/keezhperumpallam-kethu-temple-tour.webp" = "assets/images/packages/keezhperumpallam-kethu-temple-tour-from-trichy.webp"
    "assets/images/packages/kodaikanal-hill-station-tour-package.webp" = "assets/images/packages/kodaikanal-hill-station-tour-package-from-trichy.webp"
    "assets/images/packages/kolli-hills-sightseeing-taxi-service.webp" = "assets/images/packages/kolli-hills-sightseeing-taxi-service-from-trichy.webp"
    "assets/images/packages/kumbakonam-temple-tour-package.webp" = "assets/images/packages/kumbakonam-temple-tour-package-from-trichy.webp"
    "assets/images/packages/madurai-meenakshi-temple-tour.webp" = "assets/images/packages/madurai-meenakshi-temple-tour-from-trichy.webp"
    "assets/images/packages/munnar-hill-station-tour-package.webp" = "assets/images/packages/munnar-hill-station-tour-package-from-trichy.webp"
    "assets/images/packages/ooty-hill-station-tour.webp" = "assets/images/packages/ooty-hill-station-tour-from-trichy.webp"
    "assets/images/packages/pondicherry-tourist-places-taxi.webp" = "assets/images/packages/pondicherry-tourist-places-taxi-from-trichy.webp"
    "assets/images/packages/rameshwaram-temple-spiritual-tour.webp" = "assets/images/packages/rameshwaram-temple-spiritual-tour-from-trichy.webp"
    "assets/images/packages/trichy-rockfort-temple-sightseeing.webp" = "assets/images/packages/trichy-rockfort-temple-sightseeing-tour.webp"
    "assets/images/packages/samayapuram-mariamman-temple-trichy.webp" = "assets/images/packages/samayapuram-mariamman-temple-trichy-tour.webp"
    "assets/images/packages/srirangam-temple-trichy-tour.webp" = "assets/images/packages/srirangam-temple-trichy-tour-package.webp"
    "assets/images/packages/suryanar-temple-navagraha-tour.webp" = "assets/images/packages/suryanar-temple-navagraha-tour-from-trichy.webp"
    "assets/images/packages/thanjavur-big-temple-tour-package.webp" = "assets/images/packages/thanjavur-big-temple-tour-package-from-trichy.webp"
    "assets/images/packages/thingalur-chandran-temple-navagraha.webp" = "assets/images/packages/thingalur-chandran-temple-navagraha-from-trichy.webp"
    "assets/images/packages/thirunageshwaram-rahuketu-temple.webp" = "assets/images/packages/thirunageshwaram-rahuketu-temple-from-trichy.webp"
    "assets/images/packages/thirunalar-saneeswarar-temple-tour.webp" = "assets/images/packages/thirunalar-saneeswarar-temple-tour-from-trichy.webp"
    "assets/images/packages/thiruvanaikovil-jambukeswarar-temple.webp" = "assets/images/packages/thiruvanaikovil-jambukeswarar-temple-from-trichy.webp"
    "assets/images/packages/thiruvengadu-budhan-temple-navagraha.webp" = "assets/images/packages/thiruvengadu-budhan-temple-navagraha-from-trichy.webp"
    "assets/images/packages/vaitheeswaran-koil-temple-tour.webp" = "assets/images/packages/vaitheeswaran-koil-temple-tour-from-trichy.webp"
    "assets/images/packages/valparai-hill-station-tour-package.webp" = "assets/images/packages/valparai-hill-station-tour-package-from-trichy.webp"
    "assets/images/packages/vayalur-murugan-temple-trichy.webp" = "assets/images/packages/vayalur-murugan-temple-trichy-tour.webp"
    "assets/images/packages/yercaud-lake-hill-station-tour.webp" = "assets/images/packages/yercaud-lake-hill-station-tour-from-trichy.webp"
    "assets/images/logos/yesyescabs-brand-logo.svg" = "assets/images/logos/yesyescabs-brand-logo.svg"
    "assets/logo-removebg-preview.png" = "assets/images/logos/yesyescabs-brand-logo.svg"
    "assets/logo.png" = "assets/images/logos/yesyescabs-brand-logo.svg"
}

$files = Get-ChildItem -Path $srcDir -Recurse -Include *.astro,*.js,*.ts

foreach ($file in $files) {
    $content = [System.IO.File]::ReadAllText($file.FullName)
    $modified = $false
    foreach ($old in $replacements.Keys) {
        if ($content.Contains($old)) {
            $content = $content.Replace($old, $replacements[$old])
            $modified = $true
        }
    }
    if ($modified) {
        [System.IO.File]::WriteAllText($file.FullName, $content)
        Write-Host "Updated Elite: $($file.FullName)"
    }
}
