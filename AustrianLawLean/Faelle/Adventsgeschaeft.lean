import AustrianLawLean.OeZG.Geltung
import AustrianLawLean.OeZG.Offenhaltezeiten

/-!
# Fall 5.11: Das Adventsgeschäft

## Sachverhalt

Anita betreibt in einer Stadt eine Blumenhandlung (Naturblumen) und, im selben Haus, ein kleines Modegeschäft
(allgemeine Waren); beide sind gewerbliche Betriebe. Ihr Bruder Bernd führt die Filiale eines Bäckereibetriebs.
Im Dezember 2026 fragt sich Anita, wann sie aufsperren darf. Am Dienstag, dem 8. Dezember 2026 (Mariä
Empfängnis), möchte sie wegen des Adventsgeschäfts aufmachen. Am Montag, dem 7. Dezember, sieht sie, dass ein
Kunde um 21.10 Uhr noch im Laden ist. Am Donnerstag, dem 24. Dezember (Heiligabend), will sie die Blumen bis 17
Uhr verkaufen und das Modegeschäft ebenfalls so lange offenhalten. Am Samstag, dem 26. Dezember
(Stephanstag), möchte sie ebenfalls öffnen. Dazu möchte sie ihr Blumengeschäft so lange offenhalten, wie das Gesetz je Tag erlaubt: Montag bis Freitag
von 6 bis 21 Uhr und am Samstag von 6 bis 18 Uhr (zusammen 87 Stunden). Und im Warenautomaten vor dem Laden gibt es Blumen und Geschenkkarten, auch nachts.

Welche Zeiten gelten, und was ändert sich, wenn der Landeshauptmann eine Verordnung nach § 4a oder § 5
erlassen hat (deren Inhalt hier nur als Parameter angenommen wird)?

## Was der Fall zeigt

Der Fall verbindet Geltung (`OeZG.Geltung`) und Offenhaltezeiten (`OeZG.Offenhaltezeiten`) mit den Feiertagen
des Arbeitsruhegesetzes (`ARG.Feiertage`).

* **Feiertag: geschlossen:** Am 8. Dezember 2026 ist die Modeboutique ohne Verordnung nach § 5 Abs 2
  geschlossen zu halten; die Blumenhandlung nur dann nicht, wenn eine solche Verordnung (hier: Parameter, 8
  bis 12 Uhr) sie zulässt (`anita_feiertag`).
* **Kunde bei Ende:** Am Montag, dem 7. Dezember endet die Offenhaltezeit um 21 Uhr; der Kunde, der um 21 Uhr im
  Laden war, darf um 21.10 Uhr noch bedient werden (§ 10), ein Kunde, der erst später kommt, nicht
  (`anita_kunde_bei_ende`).
* **Heiligabend und Stephanstag:** Am 24. Dezember darf die Blumenhandlung bis 18 Uhr offenhalten (§ 6 Abs 1),
  das Modegeschäft nur bis 14 Uhr; der 26. Dezember ist ein Feiertag und ein Samstag, also geschlossen zu halten
  (`anita_weihnachten`).
* **72 Stunden:** Montag bis Freitag von 6 bis 21 Uhr und Samstag von 6 bis 18 Uhr sind 87 Stunden und damit
  mehr als das Höchstmaß von 72 Stunden nach § 4 Abs 3; erst eine Verordnung nach § 4a Abs 2 (hier: 90
  Stunden, Parameter) erlaubt das bei Blumen, nicht aber im Modegeschäft (`anita_wochenstunden`). Der
  Samstag reicht ohne Verordnung nur bis 18 Uhr (§ 4 Abs 1, § 3); auch das Modell der Verordnung `verordnung90`
  setzt kein `samstagEnde`. Eine Öffnung, die erst eine Verordnung nach § 4a Abs 1 (ab 5 Uhr, nach 21 Uhr)
  eröffnet, zählt für die 72 Stunden nicht mit (ErläutRV 140 BlgNR XXIII. GP zu § 4; `anrechenbar`).
* **Bernd (Bäckerei):** Die Bäckerei darf ab 5.30 Uhr aufsperren (§ 4 Abs 2), mit einer Festlegung nach § 4a
  Abs 1 Z 1 Montag bis Freitag ab 5 Uhr, am Samstag weiter ab 5.30 Uhr, weil Z 1 nur „an Werktagen ausgenommen
  Samstag“ gilt (Annahme 4 und Issue #51 in `Offenhaltezeiten`; so auch die NÖ Öffnungszeitenverordnung 2003, § 2
  Abs 1: „An Montagen bis Freitagen dürfen alle Verkaufsstellen ab 5.00 Uhr offen gehalten werden.“;
  `bernd_baeckerei`, `baeckerei_samstag_trotz_ab5Uhr`).
* **Automat:** Die Warenabgabe aus dem Automaten ist nach § 2 Z 1 ausgenommen; das Gesetz sagt dazu nichts über
  „erlaubt“, das Modell liefert `none` (`anita_automat`).
* **Strafe:** Das Offenhalten am Feiertag ohne Verordnung ist nach der GewO zu bestrafen (§ 11 Satz 1): nach § 376 Z 39 mit § 368 GewO
  mit Geldstrafe bis zu 1 090 Euro (`anita_strafe`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
Öffnungszeitengesetz 2003 § 1 (`NOR40042358`), § 2 (`NOR40090390`), § 3 (`NOR40090391`), § 4
(`NOR40090392`), § 4a (`NOR40090393`), § 5 (`NOR40090394`), § 6 (`NOR40090395`), § 7 (`NOR40042364`), § 8
(`NOR40042365`), § 9 (`NOR40042366`), § 10 (`NOR40042367`), § 11 (`NOR40090396`); Arbeitsruhegesetz § 7
(`NOR40213419`) und § 27 (`NOR40243262`).

## Nicht modelliert

* Der wirkliche Inhalt der Landesverordnungen (der Fall nimmt Parameter an), Tourismuszonen, die Bestimmung
  des Täters und die Strafbemessung.
* Der Verkauf im Umherziehen und im Straßenhandel (§ 9) kommt nur als Hilfsfunktion vor, die Frage, ob die
  Blumen aus dem Automaten „Kleinverkauf“ sind, und die Zutrittsbeschränkungen der Verkaufsstelle ebenfalls nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Adventsgeschaeft

open OeZG.Geltung OeZG.Offenhaltezeiten

/-- Anitas Blumenhandlung (Naturblumen). -/
def blumenhandlung : Verkaufsstelle := { betrieb := blumenladen, ware := .naturblumen }

/-- Anitas Modegeschäft (allgemeine Waren). -/
def modegeschaeft : Verkaufsstelle := { betrieb := blumenladen }

/-- Der Warenautomat vor dem Laden (§ 2 Z 1 ÖZG). -/
def warenautomat : Verkaufsstelle := { betrieb := { blumenladen with ausnahme := some .automat } }

/-- Angenommene Verordnung nach § 5 Abs 2: Blumen am Sonn- und Feiertag von 8 bis 12 Uhr (nur Parameter,
    keine Landesverordnung). -/
def verordnungFeiertag : Verordnung :=
  { sonnFeiertag := fun w => if w = .naturblumen then some (480, 720) else none }

/-- Angenommene Verordnung nach § 4a Abs 2: 90 Stunden Gesamtoffenhaltezeit (nur Parameter). -/
def verordnung90 : Verordnung := { gesamtStunden := some 90 }

/-- Teil 1: Am Feiertag, dem 8. Dezember 2026, ist ohne Verordnung nach § 5 alles geschlossen zu halten; mit der
    angenommenen Verordnung darf nur die Blumenhandlung zwischen 8 und 12 Uhr offen halten, nicht die Mode. -/
theorem anita_feiertag :
    tagesart ⟨2026, 12, 8⟩ = .feiertag ∧
    darfOffenHalten keine blumenhandlung ⟨2026, 12, 8⟩ 480 720 = some false ∧
    darfOffenHalten keine modegeschaeft ⟨2026, 12, 8⟩ 480 720 = some false ∧
    darfOffenHalten verordnungFeiertag blumenhandlung ⟨2026, 12, 8⟩ 480 720 = some true ∧
    darfOffenHalten verordnungFeiertag blumenhandlung ⟨2026, 12, 8⟩ 480 900 = some false ∧
    darfOffenHalten verordnungFeiertag modegeschaeft ⟨2026, 12, 8⟩ 480 720 = some false := by
  decide

/-- Teil 2: Montag, 7. Dezember 2026: Ende 21 Uhr (1260). Der Kunde bei Ende darf um 21.10 Uhr (1270) noch
    bedient werden (§ 10), ein später gekommener nicht. -/
theorem anita_kunde_bei_ende :
    fenster keine modegeschaeft ⟨2026, 12, 7⟩ = .offen 360 1260 ∧
    darfBedienen keine modegeschaeft ⟨2026, 12, 7⟩ 1270 true = some true ∧
    darfBedienen keine modegeschaeft ⟨2026, 12, 7⟩ 1270 false = some false := by
  decide

/-- Teil 3: Heiligabend (Donnerstag): Blumen bis 18 Uhr (1080), Mode bis 14 Uhr (840): Anitas Plan, die Mode bis
    17 Uhr offen zu halten, ist unzulässig, die Blumen bis 17 Uhr zulässig. Stephanstag (Samstag, Feiertag):
    geschlossen. -/
theorem anita_weihnachten :
    darfOffenHalten keine blumenhandlung ⟨2026, 12, 24⟩ 360 1020 = some true ∧
    darfOffenHalten keine modegeschaeft ⟨2026, 12, 24⟩ 360 1020 = some false ∧
    fenster keine modegeschaeft ⟨2026, 12, 26⟩ = .geschlossen ∧
    fenster keine blumenhandlung ⟨2026, 12, 26⟩ = .geschlossen := by
  decide

/-- Teil 4: Fünf Tage zu 15 Stunden (6 bis 21 Uhr) und der Samstag zu 12 Stunden (6 bis 18 Uhr) sind 87 Stunden:
    mehr als 72 Stunden; mit der angenommenen Verordnung (90 Stunden) zulässig bei Blumen, nicht im
    Modegeschäft. -/
theorem anita_wochenstunden :
    wochenGesamt [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = 87 * 60 ∧
    gesamtOk keine .naturblumen
      [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = false ∧
    gesamtOk verordnung90 .naturblumen
      [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = true ∧
    gesamtOk verordnung90 .allgemein
      [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = false := by
  decide

/-- Bernds Bäckerei-Filiale. -/
def baeckerei : Verkaufsstelle := { betrieb := blumenladen, ware := .baeckerei }

/-- Teil 4a: Die Bäckerei darf Montag, 7. Dezember ab 5.30 Uhr (330) bis 21 Uhr offen halten, mit einer
    Festlegung nach § 4a Abs 1 Z 1 ab 5 Uhr (300); am Samstag, 5. Dezember, ab 5.30 Uhr bis 18 Uhr. -/
theorem bernd_baeckerei :
    fenster keine baeckerei ⟨2026, 12, 7⟩ = .offen 330 1260 ∧
    fenster { ab5Uhr := true } baeckerei ⟨2026, 12, 7⟩ = .offen 300 1260 ∧
    fenster keine baeckerei ⟨2026, 12, 5⟩ = .offen 330 1080 ∧
    fenster { ab5Uhr := true } baeckerei ⟨2026, 12, 5⟩ = .offen 330 1080 := by
  decide

/-- Teil 5: Der Automat ist nach § 2 Z 1 ausgenommen: das Gesetz regelt ihn nicht (`none`, nicht „erlaubt“). -/
theorem anita_automat :
    darfOffenHalten keine warenautomat ⟨2026, 12, 8⟩ 0 1440 = none ∧
    geltung warenautomat.betrieb = .ausgenommen .automat := by
  decide

/-- Teil 6: Wer am Feiertag ohne Verordnung offen hält, wird nach der GewO bestraft (§ 11 Satz 1); der
    Strafrahmen ist bis 1 090 Euro (§ 376 Z 39 mit § 368 GewO). Würde gegen eine Verordnung nach § 5 Abs 3
    (Beschäftigung von Arbeitnehmern) verstoßen, gälte § 27 ARG (72 bis 2 180 Euro). -/
theorem anita_strafe :
    strafnorm false = .gewO ∧ strafrahmen .gewO false = some (0, 109000) ∧
    strafnorm true = .arg27 ∧ strafrahmen .arg27 false = some (7200, 218000) := by
  decide

end AustrianLawLean.Faelle.Adventsgeschaeft
