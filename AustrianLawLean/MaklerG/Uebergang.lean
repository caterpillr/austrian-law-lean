import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Inkrafttreten und Übergangsrecht des Maklergesetzes (§ 41, Art 1, Art 3 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 41 (`NOR40278026`), Art. 1 (`NOR40195286`), Art. 3 (`NOR12038554`).
Vorfassungen (für die Regime), am RIS gelesen am 22. Dezember 2026: § 18 bis 30. 6. 2023 (`NOR12038530`), § 41 bis 30. 6. 2023 (`NOR40251273`).

Zitate:
* **§ 41 MaklerG** (`NOR40278026`):
  * § 41 Abs 1: „§ 26 Abs. 2, § 27 Abs. 2, § 28 Z 1 und § 31a in der Fassung BGBl. I Nr. 131/2004 treten mit 15. Jänner 2005 in Kraft.“
  * § 41 Abs 2: „§ 28 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2012 tritt mit 1. Juli 2012 in Kraft.“
  * § 41 Abs 3: „§ 19 Abs. 2 tritt mit Ablauf des 2. Jänner 2018 außer Kraft.“
  * § 41 Abs 4: „§ 27 Abs. 2 und § 28 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 112/2018 treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 41 Abs 5: „§ 17a und § 18 in der Fassung des Bundesgesetzes BGBl. I Nr. 24/2023 treten mit 1. Juli 2023 in Kraft und sind auf Verträge und Tathandlungen anzuwenden, die ab diesem Zeitpunkt geschlossen bzw. gesetzt werden.“
  * § 41 Abs 6: „§ 34 Abs. 2 Z 2 sowie § 39 Abs. 1 und Abs. 4 in der Fassung des Verbraucherkreditrechts-Änderungsgesetzes 2026, BGBl. I Nr. 36/2026, treten mit 20. November 2026 in Kraft und sind auf Kreditvermittlungsverträge anzuwenden, die ab diesem Zeitpunkt geschlossen werden.“
* **Art. 3 MaklerG** (`NOR12038554`):
  * Art 3 Abs 1: „Dieses Bundesgesetz tritt mit 1. Juli 1996 in Kraft.“
  * Art 3 Abs 2: „Die Bestimmungen des Artikels I und des Artikels II, ausgenommen dessen § 30a, sind auf vor seinem Inkrafttreten geschlossene Maklerverträge nicht anzuwenden.“
  * Art 3 Abs 3: „Die in Abs. 5 angeführten Rechtsvorschriften bleiben auf am 1. Juli 1996 bestehende Vertragsverhältnisse betreffend Versicherungsmakler bis 30. Juni 1997 weiterhin anwendbar.“
  * Art 3 Abs 4: „Die Bestimmung des § 30a in Artikel II ist auf Vertragserklärungen anzuwenden, die ein Verbraucher nach Inkrafttreten dieses Bundesgesetzes abgegeben hat.“
  * Art 3 Abs 5 Satz 1: „Mit Inkrafttreten dieses Bundesgesetzes treten folgende Rechtsvorschriften außer Kraft:“
  * Art 3 Abs 5 Z 1: „§ 29 des Handelsvertretergesetzes, BGBl. Nr. 348/1921, in der bei Ablauf des 30. Juni 1996 geltenden Fassung, das ist die Fassung der Vierten Verordnung zur Einführung handelsrechtlicher Vorschriften im Lande Österreich, dRGBl. I S 1999/1938, des Bundesgesetzes vom 13. Juli 1960, BGBl. Nr. 153, und des Bundesgesetzes vom 15. Juni 1978, BGBl. Nr. 305 und die in dieser Bestimmung angeführten für andere Geschäftsvermittler geltenden Bestimmungen, soweit sie für andere Geschäftsvermittler in Kraft sind.“
  * Art 3 Abs 5 Z 2: „Die §§ 93 bis 104 des Handelsgesetzbuches, dRGBl. 1897 S 219, sowie Art. 6 Nr. 13 der Vierten Verordnung zur Einführung handelsrechtlicher Vorschriften im Lande Österreich, dRGBl. I S 1999/1938.“
  * Art 3 Abs 6: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
  * Art 3 Abs 7: „Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen ist, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“
  * Art 3 Abs 8 Satz 2: „Dasselbe gilt für Wortformen und Wortverbindungen.“
  * Art 3 Abs 9: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Dieses Modul entscheidet das zeitliche Regime für das ganze Gesetz.** Wo ein Modul unter `MaklerG` ein Ergebnis für einen konkreten Fall liefert, fragt es hier zuerst nach dem Vertragstag (`nurAbStamm`, `stammgesetzAnwendbar`): vor dem 1. 7. 1996 und ohne Tag kommt nichts aus dem MaklerG (`offen`). Begriffe und Teilbausteine, die ihr Modulkopf nennt, prüfen den Tag nicht und gelten nur für Verträge ab dem 1. 7. 1996. Welche Fassung gilt, wenn sie sich unterscheiden, entscheidet ebenfalls dieses Modul; ohne Tag ist die Antwort `offen`, nie das heutige Recht.

| Regel | Ereignis | Stichtag | Richtung | Grenztage |
|---|---|---|---|---|
| Art 3 Abs 1 und 2 | Abschluss des Maklervertrags | 1. 7. 1996 | vor dem Stichtag: Artikel I und II (ohne § 30a KSchG) nicht anwendbar | 30. 6. 1996 nein, 1. 7. 1996 ja |
| Art 3 Abs 3 | Tag der Beurteilung, Versicherungsmakler-Verhältnis besteht am 1. 7. 1996 | 30. 6. 1997 | altes Recht noch anwendbar bis einschließlich | 30. 6. 1997 ja, 1. 7. 1997 nein |
| Art 3 Abs 4 | Vertragserklärung des Verbrauchers (§ 30a KSchG) | 1. 7. 1996 | ab Stichtag | 30. 6. nein, 1. 7. ja |
| § 41 Abs 1 | Handlung | 15. 1. 2005 | §§ 26 Abs 2, 27 Abs 2, 28 Z 1, 31a neu ab | 14. 1. alt, 15. 1. neu |
| § 41 Abs 2 | Handlung | 1. 7. 2012 | § 28 Z 2 neu ab | 30. 6. alt, 1. 7. neu |
| § 41 Abs 3 | Tag der Beurteilung | 2. 1. 2018 | § 19 Abs 2 gilt bis einschließlich | 2. 1. ja, 3. 1. nein |
| BGBl I 28/2010 (Art 11 § 1) | Abschluss des Kreditvermittlungsvertrags | 11. 6. 2010 | §§ 34 Abs 2 Z 2 (Verweis auf das VKrG), 39 Abs 4 neu; ohne Übergangsregel für das MaklerG (Annahme 3) | 10. 6. alt, 11. 6. neu |
| § 41 Abs 4 | Handlung | 29. 12. 2018 | §§ 27 Abs 2, 28 Z 1 neu ab | 28. 12. alt, 29. 12. neu |
| § 41 Abs 5 | Vertragsschluss beziehungsweise Tathandlung | 1. 7. 2023 | §§ 17a, 18 neu ab | 30. 6. alt, 1. 7. neu |
| § 41 Abs 6 | Abschluss des Kreditvermittlungsvertrags | 20. 11. 2026 | §§ 34 Abs 2 Z 2, 39 Abs 1 und 4 neu ab | 19. 11. alt, 20. 11. neu |

Der Tag der Kundmachung von BGBl. I Nr. 112/2018 ist nicht am BGBl gelesen; der Stichtag 29. 12. 2018 ist das Inkrafttretensdatum, das das RIS am § 27 (`NOR40212703`) führt.

## Rechtsprechung

OGH: unter § 41 und Art. 3 je 0 Rechtssätze (Abfrage 22. 12. 2026); 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt.
**OGH 1 Ob 384/97w** vom 28. 4. 1998 (Entscheidungstext gelesen): Auf vor dem 1. 7. 1996 geschlossene Maklerverträge ist das bisherige Recht (§ 29 HVG 1921 samt den dort genannten Vorschriften) anzuwenden, auch wenn das Vertragsverhältnis über den Stichtag hinaus andauert (Art 3 Abs 2); eine Rückwirkung ist, abgesehen vom Fall des Abs 4, nicht vorgesehen. Bestätigt `stammgesetzAnwendbar`.
VwGH: nichts zum Übergangsrecht. VfGH: G168/2024 betrifft den § 17a in der Fassung BGBl I 24/2023 inhaltlich (`MaklerG.Provision`), nicht das Übergangsrecht.

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt):
* Art 3 Abs 2 nimmt vor dem 1. 7. 1996 geschlossene Maklerverträge von den Artikeln I und II aus, Abs 3 lässt die in Abs 5 angeführten Vorschriften für am 1. 7. 1996 bestehende Versicherungsmakler-Verhältnisse nur bis 30. 6. 1997 weitergelten. Für ein solches Verhältnis fallen danach diese Vorschriften und, nach Abs 2, das MaklerG weg (`versicherungsmakler_nach_1997_keins`); das ABGB bleibt. Ob nach der Jahresfrist des Abs 3 doch das MaklerG greift, ist eine Auslegungsfrage, die das Modell nicht entscheidet; die Gesetzesmaterialien sind nicht gelesen.
* § 41 Abs 1, 2 und 4 sagen nur, wann die neue Fassung in Kraft tritt, nicht, was für früher geschlossene Verträge gilt. Das Modell knüpft an den Tag der Handlung an und lässt das Ergebnis bei einem früheren Vertrag `offen`.
* § 41 Abs 5 knüpft an ‚Verträge und Tathandlungen‘ an. Das Modell liest die zivilrechtliche Seite (§ 17a Abs 1 bis 5, § 18) über den Vertragstag und die Verwaltungsstrafe (§ 17a Abs 7) über den Tag der Tathandlung (Annahme).

## Befunde

* **Kein Vertragstag, kein Regime (`ohne_vertragstag_offen`).**
* **§ 41 Abs 5 und Abs 6 wirken nicht zurück:** ein am 30. 6. 2023 geschlossener Vertrag bleibt beim alten § 18 (`regime17a_grenze`), ein am 19. 11. 2026 geschlossener Kreditvermittlungsvertrag bei den alten §§ 34 und 39 (`regimeKredit_grenze`).

**Annahmen:** (1) Stichtage und Vertragstage sind Kalendertage, ‚ab‘ und ‚mit‘ schließen den Stichtag ein. (2) Art 3 Abs 4 (‚nach Inkrafttreten‘): der 1. 7. 1996 zählt als nach dem Inkrafttreten, weil das Gesetz an diesem Tag schon gilt. (3) Art 10 BGBl I 28/2010 (Änderung des MaklerG) hat keine Übergangsbestimmung (Art 11 § 2 betrifft nur das ABGB, am BGBl gelesen am 22. Dezember 2026); nach dem Vertragstag entscheidet § 5 ABGB (keine Rückwirkung, nicht gelesen).

## Nicht modelliert

* @nicht-modelliert art3/abs5/satz1: Außerkrafttreten anderer Vorschriften; welche Verträge sie noch erfasst, regelt Abs 2 und 3 (dort gerechnet).
* @nicht-modelliert art3/abs5/z1: Aufzählung der aufgehobenen Vorschrift (§ 29 HVG 1921), ohne Rechenregel; ihr Inhalt ist nicht gelesen.
* @nicht-modelliert art3/abs5/z2: Aufzählung der aufgehobenen Vorschriften (§§ 93 bis 104 HGB), ohne Rechenregel; ihr Inhalt ist nicht gelesen.
* @nicht-modelliert art3/abs6: Verweisungsregel (jeweils geltende Fassung), ohne prüfbare Voraussetzung.
* @nicht-modelliert art3/abs7: Verweisungsregel, ohne prüfbare Voraussetzung.
* @nicht-modelliert art3/abs8/satz1: Begriffsersetzung in anderen Gesetzen.
* @nicht-modelliert art3/abs8/satz2: Begriffsersetzung in anderen Gesetzen.
* @nicht-modelliert art3/abs9: Vollziehungsklausel.
* @nicht-modelliert art1/t1/satz1: Umsetzungshinweis zum Unionsrecht (BGBl I 107/2017), ohne Rechtsregel.
* @nicht-modelliert art1/z1: Umsetzungshinweis (Richtlinie 2014/65/EU und Verordnung (EU) 600/2014), ohne Rechtsregel.
* @nicht-modelliert art1/z2: Umsetzungshinweis (delegierte Richtlinie und Verordnung), ohne Rechtsregel.
* @nicht-modelliert art1/z3: Umsetzungshinweis (delegierte Verordnung (EU) 2017/567), ohne Rechtsregel.

Keine Rechtsauskunft. Siehe README.

## Mutation

Stand 22. Dezember 2026, die bei der Review-Behebung geänderten Definitionen: 3 gültige Mutanten, 3 getötet.
-/

-- Modultabelle: § 41, Art 1, Art 3 MaklerG (Inkrafttreten und Übergangsrecht: das zeitliche Regime des Gesetzes) | `regime17a_grenze`, `regimeKredit_grenze`, `versicherungsmakler_nach_1997_keins`, `ohne_vertragstag_offen`

namespace AustrianLawLean.MaklerG.Uebergang

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Das Ergebnis einer Regime-Frage: alte oder neue Fassung, oder offen. -/
inductive Regime where
  | alt
  | neu
  | offen
  deriving DecidableEq, Repr

/-- Tag des Inkrafttretens des Gesetzes (Art 3 Abs 1). -/
def inkraftStamm : Datum := ⟨1996, 7, 1⟩
/-- § 41 Abs 1. -/
def inkraft131von2004 : Datum := ⟨2005, 1, 15⟩
/-- § 41 Abs 2. -/
def inkraft34von2012 : Datum := ⟨2012, 7, 1⟩
/-- § 41 Abs 3: letzter Tag, an dem § 19 Abs 2 gilt. -/
def letzterTag19Abs2 : Datum := ⟨2018, 1, 2⟩
/-- § 41 Abs 4: Inkrafttretensdatum nach RIS. -/
def inkraft112von2018 : Datum := ⟨2018, 12, 29⟩
/-- Art 11 § 1 BGBl I 28/2010: Änderungen des MaklerG (§§ 34 und 39). -/
def inkraft28von2010 : Datum := ⟨2010, 6, 11⟩
/-- § 41 Abs 5. -/
def inkraft24von2023 : Datum := ⟨2023, 7, 1⟩
/-- § 41 Abs 6. -/
def inkraft36von2026 : Datum := ⟨2026, 11, 20⟩
/-- Art 3 Abs 3: letzter Tag der alten Vorschriften für Versicherungsmakler. -/
def letzterTagAltrechtVersicherung : Datum := ⟨1997, 6, 30⟩

/-- Ist der Tag am Stichtag oder später? Ohne Tag `offen`. -/
def ab (stichtag : Datum) (tag : Option Datum) : Wertung :=
  match tag with
  | none => .offen
  | some t => ofBool (Datum.le stichtag t)

/-- @key art3/abs1, art3/abs2

    Art 3 Abs 1 und 2: Sind die Artikel I (Maklergesetz) und II (Änderungen des KSchG, also §§ 30b, 30c und 31 KSchG; § 30a ausgenommen) auf den Maklervertrag anzuwenden? Ab dem 1. 7. 1996 geschlossene: ja; früher geschlossene: nein; ohne Vertragstag: offen. -/
def stammgesetzAnwendbar (maklervertrag : Option Datum) : Wertung := ab inkraftStamm maklervertrag

/-- Ergebnis des Maklergesetzes nur für ab dem 1. 7. 1996 geschlossene Verträge (Art 3 Abs 2); sonst, auch ohne Vertragstag, `offen`: Das MaklerG sagt dann nichts. -/
def nurAbStamm (maklervertrag : Option Datum) (ergebnis : Wertung) : Wertung :=
  if stammgesetzAnwendbar maklervertrag = .ja then ergebnis else .offen

/-- @key art3/abs3

    Art 3 Abs 3: Bleiben die in Abs 5 angeführten Vorschriften am Tag `tag` auf ein Versicherungsmakler-Verhältnis anwendbar? Voraussetzung: das Verhältnis bestand am 1. 7. 1996 (`bestandAm1Juli1996`). -/
def altrechtVersicherungsmaklerWeiter (bestandAm1Juli1996 : Option Bool) (tag : Datum) : Wertung :=
  match bestandAm1Juli1996 with
  | none => if Datum.le tag letzterTagAltrechtVersicherung then .offen else .nein
  | some b => ofBool (b && Datum.le tag letzterTagAltrechtVersicherung)

/-- @key art3/abs4

    Art 3 Abs 4: § 30a KSchG ist auf Vertragserklärungen eines Verbrauchers anzuwenden, die er nach dem Inkrafttreten abgegeben hat (Annahme 2). -/
def paragraph30aAnwendbar (vertragserklaerung : Option Datum) : Wertung := ab inkraftStamm vertragserklaerung

/-- Regel ohne Übergangsbestimmung (§ 41 Abs 1, 2, 4): Eine Handlung vor dem Stichtag richtet sich nach der alten Fassung; eine spätere nur dann nach der neuen, wenn auch der Vertrag ab dem Stichtag geschlossen wurde; sonst offen. -/
def regimeOhneUebergangsregel (stichtag : Datum) (vertrag handlung : Option Datum) : Regime :=
  match handlung with
  | none => .offen
  | some h =>
    if Datum.lt h stichtag then .alt
    else match vertrag with
      | none => .offen
      | some v => if Datum.lt v stichtag then .offen else .neu

/-- @key p41/abs1

    § 41 Abs 1: §§ 26 Abs 2, 27 Abs 2, 28 Z 1 und 31a in der Fassung BGBl I 131/2004 ab dem 15. 1. 2005. -/
def regime2005 (vertrag handlung : Option Datum) : Regime := regimeOhneUebergangsregel inkraft131von2004 vertrag handlung

/-- @key p41/abs2

    § 41 Abs 2: § 28 Z 2 in der Fassung BGBl I 34/2012 ab dem 1. 7. 2012. -/
def regime2012 (vertrag handlung : Option Datum) : Regime := regimeOhneUebergangsregel inkraft34von2012 vertrag handlung

/-- @key p41/abs3

    § 41 Abs 3: Gilt der § 19 Abs 2 (Vorbehalt der Vorschriften für Freie Makler nach dem BörseG) am Tag `tag`? -/
def boersegVorbehaltGilt (tag : Datum) : Bool := Datum.le inkraftStamm tag && Datum.le tag letzterTag19Abs2

/-- @key p41/abs4

    § 41 Abs 4: §§ 27 Abs 2 und 28 Z 1 in der Fassung BGBl I 112/2018 ab dem 29. 12. 2018. -/
def regime2018 (vertrag handlung : Option Datum) : Regime := regimeOhneUebergangsregel inkraft112von2018 vertrag handlung

/-- @key p41/abs5

    § 41 Abs 5 für die Zivilrechtsseite: §§ 17a und 18 in der Fassung BGBl I 24/2023 gelten für ab dem 1. 7. 2023 geschlossene Verträge; ohne Vertragstag offen. -/
def regime17a (vertrag : Option Datum) : Regime :=
  match vertrag with
  | none => .offen
  | some v => if Datum.lt v inkraft24von2023 then .alt else .neu

/-- @key p41/abs5

    § 41 Abs 5 für Tathandlungen (Verwaltungsstrafe): ab dem 1. 7. 2023 gesetzt. -/
def regimeTathandlung (tathandlung : Option Datum) : Regime := regime17a tathandlung

/-- @key p41/abs6

    § 41 Abs 6: §§ 34 Abs 2 Z 2 und 39 Abs 1 und 4 in der Fassung BGBl I 36/2026 für ab dem 20. 11. 2026 geschlossene Kreditvermittlungsverträge. -/
def regimeKredit (kreditvermittlungsvertrag : Option Datum) : Regime :=
  match kreditvermittlungsvertrag with
  | none => .offen
  | some v => if Datum.lt v inkraft36von2026 then .alt else .neu

/-- Art 3 Abs 1 und 2 an den Grenztagen. -/
theorem stammgesetz_grenze :
    stammgesetzAnwendbar (some ⟨1996, 6, 30⟩) = .nein ∧ stammgesetzAnwendbar (some ⟨1996, 7, 1⟩) = .ja ∧
    stammgesetzAnwendbar none = .offen ∧ paragraph30aAnwendbar (some ⟨1996, 6, 30⟩) = .nein ∧ paragraph30aAnwendbar (some ⟨1996, 7, 1⟩) = .ja := by
  decide

/-- Art 3 Abs 3: altes Recht bis zum 30. 6. 1997 für bestehende Verhältnisse, danach nicht mehr; für nicht am 1. 7. 1996 bestehende nie. -/
theorem altrecht_versicherung_grenze :
    altrechtVersicherungsmaklerWeiter (some true) ⟨1997, 6, 30⟩ = .ja ∧ altrechtVersicherungsmaklerWeiter (some true) ⟨1997, 7, 1⟩ = .nein ∧
    altrechtVersicherungsmaklerWeiter (some false) ⟨1996, 7, 2⟩ = .nein ∧ altrechtVersicherungsmaklerWeiter none ⟨1996, 8, 1⟩ = .offen ∧
    altrechtVersicherungsmaklerWeiter none ⟨1997, 8, 1⟩ = .nein ∧
    altrechtVersicherungsmaklerWeiter none ⟨1997, 6, 30⟩ = .offen ∧ altrechtVersicherungsmaklerWeiter none ⟨1997, 7, 1⟩ = .nein ∧
    regimeTathandlung (some ⟨2023, 6, 30⟩) = .alt ∧ regimeTathandlung (some ⟨2023, 7, 1⟩) = .neu ∧ regimeTathandlung none = .offen := by
  decide

/-- Ein vor dem 1. 7. 1996 geschlossenes Versicherungsmakler-Verhältnis hat nach dem 30. 6. 1997 weder die in Abs 5 angeführten Vorschriften (Abs 3) noch nach Abs 2 das MaklerG; das ABGB ist davon unberührt. -/
theorem versicherungsmakler_nach_1997_keins :
    stammgesetzAnwendbar (some ⟨1990, 5, 2⟩) = .nein ∧ altrechtVersicherungsmaklerWeiter (some true) ⟨1998, 1, 1⟩ = .nein := by
  decide

/-- Art 3 Abs 2: Ein Ergebnis gibt es nur für ab dem 1. 7. 1996 geschlossene Verträge. -/
theorem nurAbStamm_grenzfaelle :
    nurAbStamm (some ⟨1996, 7, 1⟩) .nein = .nein ∧ nurAbStamm (some ⟨1996, 6, 30⟩) .ja = .offen ∧ nurAbStamm none .ja = .offen := by
  decide

/-- § 41 Abs 1, 2 und 4 an den Grenztagen. -/
theorem regime_ohne_uebergangsregel_grenzen :
    regime2005 (some ⟨2003, 1, 1⟩) (some ⟨2005, 1, 14⟩) = .alt ∧ regime2005 (some ⟨2005, 1, 15⟩) (some ⟨2005, 1, 15⟩) = .neu ∧
    regime2005 (some ⟨2003, 1, 1⟩) (some ⟨2005, 1, 15⟩) = .offen ∧ regime2012 (some ⟨2012, 6, 30⟩) (some ⟨2012, 6, 30⟩) = .alt ∧
    regime2012 (some ⟨2012, 7, 1⟩) (some ⟨2012, 7, 1⟩) = .neu ∧ regime2018 (some ⟨2018, 12, 28⟩) (some ⟨2018, 12, 28⟩) = .alt ∧
    regime2018 (some ⟨2018, 12, 29⟩) (some ⟨2018, 12, 29⟩) = .neu ∧ regime2018 none (some ⟨2026, 1, 1⟩) = .offen ∧
    regime2018 (some ⟨2026, 1, 1⟩) none = .offen := by
  decide

/-- § 41 Abs 3 an den Grenztagen. -/
theorem boerseg_grenze :
    boersegVorbehaltGilt ⟨2018, 1, 2⟩ = true ∧ boersegVorbehaltGilt ⟨2018, 1, 3⟩ = false ∧ boersegVorbehaltGilt ⟨1996, 6, 30⟩ = false ∧
    boersegVorbehaltGilt ⟨1996, 7, 1⟩ = true := by
  decide

/-- § 41 Abs 5 an den Grenztagen: 30. 6. 2023 alt, 1. 7. 2023 neu. -/
theorem regime17a_grenze :
    regime17a (some ⟨2023, 6, 30⟩) = .alt ∧ regime17a (some ⟨2023, 7, 1⟩) = .neu ∧
    regimeTathandlung (some ⟨2023, 6, 30⟩) = .alt ∧ regimeTathandlung (some ⟨2023, 7, 1⟩) = .neu := by
  decide

/-- § 41 Abs 6 an den Grenztagen: 19. 11. 2026 alt, 20. 11. 2026 neu. -/
theorem regimeKredit_grenze :
    regimeKredit (some ⟨2026, 11, 19⟩) = .alt ∧ regimeKredit (some ⟨2026, 11, 20⟩) = .neu := by
  decide

/-- Ohne Vertrags- oder Handlungstag bleibt jedes Regime offen. -/
theorem ohne_vertragstag_offen (h : Option Datum) :
    stammgesetzAnwendbar none = .offen ∧ regime17a none = .offen ∧ regimeKredit none = .offen ∧
    regime2005 h none = .offen ∧ regime2012 h none = .offen ∧ regime2018 h none = .offen := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end AustrianLawLean.MaklerG.Uebergang
