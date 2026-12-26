import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Burgenländisches Vergaberechtsschutzgesetz: Fristen der Nachprüfung, Beginn bei fehlender Mitteilung, Entscheidungsfrist (§§ 4, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000601, Gesamtfassung vom 23. Dezember 2026 (Bgld. VergRSG). Dokumentnummern:
§ 4 `LBG40020111`, § 20 `LBG40020126`, § 13 `LBG40020119` (Feststellung). Die übrigen Zitate stehen im Modul
`LandesVergabe.Nachpruefung` (Kopf).

**§ 4 Abs 1 Bgld. VergRSG** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer
Übermittlung bzw. Bereitstellung der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen
zehn Tagen einzubringen, über den Postweg oder einer anderen geeigneten Übermittlung binnen 15 Tagen. Die Frist beginnt mit der
Übermittlung bzw. Bereitstellung der Entscheidung bzw. der erstmaligen Verfügbarkeit der Bekanntmachung.“

**§ 4 Abs 2 Bgld. VergRSG** (Auszug): „Wenn die Entscheidung der Antragstellerin oder dem Antragsteller weder übermittelt noch
bereitgestellt wurde und auch keine Bekanntmachung der Entscheidung erfolgte, beginnt die Frist ab dem Zeitpunkt zu laufen, in dem
die Antragstellerin oder der Antragsteller von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte
können.“

**§ 20 Abs 1 Bgld. VergRSG** (Auszug): „Über Anträge auf Nichtigerklärung von Entscheidungen einer Auftraggeberin oder eines
Auftraggebers ist unverzüglich, spätestens sechs Wochen nach Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Landesgesetz tritt mit dem Ablauf des Tages seiner Kundmachung in Kraft und hebt das Burgenländische Vergabe-Nachprüfungsgesetz (VNPG,
LGBl. Nr. 34/2003) auf (§ 26 Abs 1). § 4 steht in der Fassung LGBl. Nr. 43/2018 (§ 26 Abs 4), laut RIS seit dem 22. August 2018
(`inkraft`); davor begann die Frist etwa mit der Absendung. § 20 Abs 1 lautete damals schon wie heute (§ 26 Abs 4 nennt nur Abs 2):
Dass auch die Entscheidungsfrist für früher eingeleitete Verfahren ohne Ergebnis bleibt, ist vorsichtiger als das Gesetz. Bereits eingeleitete Vergabeverfahren sind nach der
Rechtslage bei ihrer Einleitung zu Ende zu führen (§ 25 Abs 4). Verfahren, die beim
Unabhängigen Verwaltungssenat anhängig waren, und ein bereits anhängiges Nachprüfungsverfahren für einstweilige Verfügungen laufen nach
dem VNPG weiter (§ 25 Abs 1). Für ein vor dem 22. August 2018 eingeleitetes Vergabeverfahren gibt das Modell kein Ergebnis (`none`).

## Lesarten

* **Kenntnis als Beginn (§ 4 Abs 2):** Der Wortlaut sagt, ab wann die Frist läuft, nennt aber die Dauer nicht eigens, und ohne
  Übermittlung gibt es keinen Weg, nach dem Abs 1 zwischen zehn und 15 Tagen wählt. Das Modell liest die Zahlen des Abs 1 als
  Rahmen und gibt das Ende als Spanne (`kenntnisFristende`).
* **Sechs Wochen (§ 20 Abs 1):** 42 Tage. Die Entscheidungsfrist ist eine Ordnungsfrist; das Gesetz nennt keine Rechtsfolge
  (Fristsetzungsantrag nach § 38 VwGG: siehe gemeinsamer Rahmen).

## Rechtsprechung

Abgefragt am 23. und 24. Dezember 2026. VwGH, Normtreffer ‚LVergRG Bgld 2006 §8‘ und ‚§11‘, also die frühere Fassung des Gesetzes: Die beiden
Treffer (Ro 2025/04/0018, 17. Dezember 2025, ECLI:AT:VWGH:2025:RO2025040018.J10 und .J11) betreffen die einstweilige Verfügung und die
Wirkung einer Aufhebung, nicht die Fristen der §§ 4 und 20. Ein Treffer zur Entscheidungsfrist des § 20 gibt es nicht. Die Fristen
sind deshalb nach dem Wortlaut der heutigen Fassung gelesen.

* LVwG Burgenland S VNP/13/2024.002/022, 19. September 2024, ECLI:AT:LVWGBU:2024:S.VNP.13.2024.002.022, § 4 Abs 1: Kenntnis von der
  Zuschlagsentscheidung am 5. Juli 2024, Antrag am 15. Juli 2024 eingelangt, rechtzeitig (zehn Tage, der Tag der Kenntnis zählt nicht).

LVwG Burgenland, Volltextsuche ‚Bgld. VergRSG‘ (zwölf Treffer, sechs davon nach Stichworten zur Rechtzeitigkeit durchgesehen): Außer
der genannten stellen weitere Entscheidungen die Rechtzeitigkeit nur fest. Eine Entscheidung zu § 4 Abs 2 oder Abs 3 wurde dabei nicht
gefunden; die übrigen sechs Treffer wurden nicht gelesen.

## Befunde

* **Bei Kenntnis ohne Mitteilung bleibt die Dauer offen (`bgld_kenntnis_offen`):** § 4 Abs 2 nennt keine Zahl; das Ende liegt zwischen
  dem zehnten und dem 15. Tag.

## Nicht modelliert

* § 3 Abs 2 (Ausscheiden und Zuschlagsentscheidung in einem Antrag) und § 5 Abs 3 (unrichtig angegebene Behörde).

* Das Verfahren nach § 5 (Inhalt und Zulässigkeit des Antrags) und die Parteistellung (§ 6); die Frist der Bieter, Einwendungen zu erheben
  (zehn Tage ab Bekanntmachung der Verfahrenseinleitung).
* Einstweilige Verfügung und Feststellungsverfahren stehen in `LandesVergabe.Verfuegung`, `LandesVergabe.Feststellung` und `LandesVergabe.Rechtsfolgen`;
  Gebühren und Ersatz (§§ 21 bis 23) stehen in `BgldVergRSG.Gebuehren`.
* § 20 Abs 1 Satz 2 (Ausfertigung einer mündlich verkündeten Entscheidung spätestens zwei Monate nach der Verkündung).
-/

-- Modultabelle: § 4 Abs 1 bis 3 und § 20 Abs 1 Bgld. VergRSG: Nachprüfungsfristen, Kenntnis-Beginn, Entscheidungsfrist sechs Wochen | `bgld_kenntnis_offen`

namespace AustrianLawLean.BgldVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Die §§ 4 und 20 in der Fassung LGBl. Nr. 43/2018 (§ 26 Abs 4), laut RIS seit dem 22. August 2018. -/
def inkraft : Datum := ⟨2018, 8, 22⟩

/-- § 4 Abs 1 Bgld. VergRSG: die Nachprüfungsfrist in Tagen (zehn bzw. 15 Tage). -/
def frist (eingeleitet : Datum) (w : Zustellweg) : Option Nat :=
  abInkraft inkraft eingeleitet (antragsfristTage w)

/-- § 4 Abs 1 Bgld. VergRSG als Datum: das Fristende ab `beginn` (Übermittlung, Bereitstellung oder Bekanntmachung), begrenzt durch Zuschlag oder
Widerruf (siehe `LandesVergabe.Nachpruefung.mitZuschlagsgrenze`). -/
def fristEnde (eingeleitet beginn : Datum) (w : Zustellweg) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  if beginn.jahr < inkraft.jahr then none else
  (frist eingeleitet w).bind fun t =>
    covidFreiAntrag beginn t (some (antragsEnde beginn t zuschlagOderWiderruf antragstag))

/-- § 4 Abs 2 (Lesart, siehe Kopf): ohne Übermittlung, Bereitstellung und Bekanntmachung beginnt die Frist mit der Kenntnis oder dem
Kennenmüssen (`kenntnisTag`); die Dauer bleibt zwischen den zehn und 15 Tagen des Abs 1 offen. -/
def kenntnisFristende (eingeleitet kenntnisTag : Datum) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  covidFreiAntrag kenntnisTag 15 <|
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag
      (.bis (Fristende.Ende.aus (fristende kenntnisTag 10).frueh (fristende kenntnisTag 15).spaet)))

/-- § 20 Abs 1 Bgld. VergRSG: Liegt die Entscheidung innerhalb von sechs Wochen (42 Tagen) nach Einlangen? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) : Option Wertung.Wertung :=
  covidFrei einlangen 42 <|
    abInkraft inkraft eingeleitet (innerhalbTage einlangen entscheidung 42)

/-- § 4 Abs 3 Bgld. VergRSG und § 33 AVG: die Anfechtung der Ausschreibung als Kalenderdatum (`ausschreibungsEnde` im gemeinsamen Modul: letzter sicherer
Tag acht Tage vor Ablauf der Angebotsfrist, der siebte Tag davor nur offen, freie Tage beidseitig), begrenzt durch Zuschlag oder Widerruf.
`bekanntmachung` und `angebotsfristEnde` sind Kalendertage. Kein Ergebnis für ein früher eingeleitetes Verfahren, eine Bekanntmachung vor
2018 oder ein Ende der Angebotsfrist nicht nach ihr. -/
def ausschreibungEnde (eingeleitet bekanntmachung angebotsfristEnde : Datum) (direktMitBek elektronisch : Bool) (w : Zustellweg)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  covidFreiAntrag bekanntmachung (max (antragsfristTage w) (angebotsfristEnde.toTag - bekanntmachung.toTag - 7)) <|
    if bekanntmachung.jahr < inkraft.jahr || Datum.le angebotsfristEnde bekanntmachung then none else
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag
      (.bis (ausschreibungsEnde bekanntmachung angebotsfristEnde direktMitBek elektronisch w)))

/-- § 4 Abs 3 Bgld. VergRSG: Angebotsfrist bis Montag, 30. März 2026: sicher bis Freitag, 20. März, offen bis Montag, 23. März; nach dem Zuschlag nicht mehr. -/
example : ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 10⟩ =
      some (.bis (.offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true .elektronischOderBekanntmachung (some ⟨2026, 3, 9⟩) ⟨2026, 3, 10⟩ =
      some .nichtMehrZulaessig := by
  decide +kernel

/-- Übergang (§ 25 Abs 4): Am 22. August 2018 eingeleitet gilt die Fassung, am Tag davor gibt das Modell kein Ergebnis. -/
theorem bgld_vergabe_geltungsbeginn_grenze :
    frist ⟨2018, 8, 21⟩ .elektronischOderBekanntmachung = none ∧
    frist ⟨2018, 8, 22⟩ .elektronischOderBekanntmachung = some 10 := by
  decide +kernel

/-- § 4 Abs 2: Bei Kenntnis am Montag, 2. März 2026, liegt das Ende zwischen dem 12. und dem 17. März 2026. -/
theorem bgld_kenntnis_offen :
    kenntnisFristende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ none ⟨2026, 3, 9⟩ =
      some (.bis (.offen (⟨2026, 3, 12⟩ : Datum).toTag (⟨2026, 3, 17⟩ : Datum).toTag)) := by
  decide +kernel

/-- § 4 Abs 1: auf dem Postweg 15 Tage. -/
example : frist ⟨2026, 1, 5⟩ .postOderAnders = some 15 := by
  decide +kernel

/-- § 20 Abs 1: Einlangen am 2. März 2026; der 13. April 2026 ist innerhalb, der 14. April nicht. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by
  decide +kernel

/-- Eine Bekanntmachung im Jahr 2018 nach dem Inkrafttreten hat ein Ergebnis. -/
example : (fristEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ .elektronischOderBekanntmachung none ⟨2018, 12, 20⟩).isSome = true := by
  decide +kernel

/-- Ränder der Ausschreibungsanfechtung: Endet die Angebotsfrist nicht nach der Bekanntmachung, gibt es kein Ergebnis; bei 21 Tagen
verlängern nur elektronische Unterlagen; eine Bekanntmachung im Jahr 2018 nach dem Inkrafttreten hat ein Ergebnis. -/
example :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ = none ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ =
      some (.bis (.offen (⟨2026, 3, 13⟩ : Datum).toTag (⟨2026, 3, 16⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false false .elektronischOderBekanntmachung none ⟨2026, 3, 3⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    (ausschreibungEnde ⟨2018, 12, 18⟩ ⟨2018, 12, 19⟩ ⟨2019, 1, 31⟩ false true .elektronischOderBekanntmachung none
      ⟨2018, 12, 20⟩).isSome = true := by
  decide +kernel

/-- COVID-19: Grenzen der Fenster, je ein Tag davor mit Ergebnis und am ersten Tag des Fensters ohne. -/
example :
    (kenntnisFristende ⟨2019, 1, 7⟩ ⟨2020, 3, 1⟩ none ⟨2020, 2, 3⟩).isSome = true ∧
    kenntnisFristende ⟨2019, 1, 7⟩ ⟨2020, 3, 2⟩ none ⟨2020, 2, 3⟩ = none ∧
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 3⟩ ⟨2020, 6, 30⟩).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 4⟩ ⟨2020, 6, 30⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 6⟩ ⟨2020, 3, 16⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 7⟩ ⟨2020, 3, 17⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 12⟩ ⟨2020, 3, 23⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 13⟩ ⟨2020, 3, 24⟩ false true .elektronischOderBekanntmachung none ⟨2020, 1, 20⟩ = none := by
  decide +kernel

end AustrianLawLean.BgldVergRSG.Nachpruefung
