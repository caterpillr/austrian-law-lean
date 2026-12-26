import AustrianLawLean.FSVG.Beitrag

/-!
# Besondere Pensionsleistung aus dem Pensionsfonds der Ziviltechniker (§§ 20c bis 20f, § 33 FSVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Freiberuflichen-Sozialversicherungsgesetz,
BGBl. Nr. 624/1978, Gesetzesnummer 10008423: § 20c (`NOR40220810`), § 20d (`NOR40220811`), § 20e
(`NOR40146622`), § 20f (`NOR40146623`), § 33 (`NOR40146625`).

Die Leistungen und Anwartschaften des Pensionsfonds der Bundeskammer der Architekten und Ingenieurkonsulenten sind
auf die Sozialversicherung übergegangen. Wer am 31. Jänner 2014 eine Leistung bezog (§ 20c) oder am 31. Dezember
2012 eine Anwartschaft hatte (§ 20d), erhält statt dessen eine Besondere Pensionsleistung.

Zitate:
* **§ 20c FSVG:** „Personen, die am 31. Jänner 2014 Anspruch auf eine Leistung des Pensionsfonds nach dem Statut der
  Wohlfahrtseinrichtungen der Bundeskammer der Architekten und Ingenieurkonsulenten“; „gebührt diese Leistung ab
  1. Februar 2014 als Besondere Pensionsleistung nach diesem Bundesgesetz“.
* **§ 20d Z 2 lit a FSVG:** „wenn das im Feststellungsbescheid nach § 33 des Statuts der Wohlfahrtseinrichtungen
  festgestellte frühestmögliche Pensionsanfallsalter vollendet ist.“
* **§ 20d Z 2 lit b FSVG:** „wobei die Wartezeit (Mindestversicherungszeit) 96 erworbene Beitragsmonate bei Eintritt der
  Erwerbsunfähigkeit nach Vollendung des 50. Lebensjahres beträgt.“
* **§ 20d Z 1 lit f FSVG:** „die im Bescheid ausgewiesene Mindestpension bei Berufsunfähigkeit, wobei diese nur dann
  gebührt, wenn die Berufsbefugnis als ZiviltechnikerIn zum Stichtag (§ 113 Abs. 2 GSVG) aufrecht ist“.
* **§ 20e FSVG:** „Dabei ist für die Berechnung der Witwen(Witwer)pension abweichend von § 145 Abs. 2 GSVG
  einheitlich der Hundertsatz von 60 anzuwenden.“
* **§ 33 Abs 3 FSVG:** „Mit Ausnahme für Personen, die ausschließlich eine Alterspension als Besondere Pensionsleistung
  nach § 20c beziehen, gelten Zeiten, die im Feststellungsbescheid nach § 33 in Verbindung mit § 31 des Statuts der
  Wohlfahrtseinrichtungen als Versicherungszeiten auf Grund einer Beitragsverpflichtung festgestellt wurden, als
  Beitragszeiten der Pflichtversicherung auf Grund einer Erwerbstätigkeit nach diesem Bundesgesetz“.
* **§ 33 Abs 7 FSVG:** „Die Vorschusszahlung ist in der Höhe der im Jänner 2014 ausgezahlten Leistung des Pensionsfonds am
  1. Februar 2014 auszuzahlen.“
* **§ 33 Abs 8 FSVG:** „Leistungen des Pensionsfonds, die ab 1. Februar 2014 als Besondere Pensionsleistung nach § 20c
  gebühren, sind erstmals mit 1. Jänner 2015 anzupassen.“
* **§ 33 Abs 9 FSVG:** „die Besondere Pensionsleistung gebührt in diesen Fällen ab dem der Bescheiderlassung folgenden
  Monatsersten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Frühere Fassungen:** § 20c (`NOR40146620`) und § 20d (`NOR40146621`), gelesen in der Fassung vom 1. Juni 2015,
nannten statt der Sozialversicherungsanstalt der Selbständigen die der gewerblichen Wirtschaft; in den gerechneten
Regeln (Stichtage, Alter, 96 Monate, Mindestpension) sind sie gleich. § 33 hat im RIS nur die Fassung ab 11. Jänner 2013.

## Geltungsbeginn

§ 33 Abs 1 Z 1: §§ 20c bis 20f traten mit 1. Jänner 2013 in Kraft; § 20b trat mit Ablauf des 31. Dezember 2012 außer
Kraft. Die Besondere Pensionsleistung gebührt frühestens ab 1. Februar 2014 (§§ 20c, 20d). Die Funktionen mit
einem Stichtag geben für frühere Tage keine Antwort.

## Rechtsprechung

Rechtssätze (26. Dezember 2026): VwGH, Justiz und VfGH, `ris.py judikatur "FSVG §20c"`, `"FSVG §20d"`, `"FSVG §33"`: keine.

Entscheidungstexte (26. Dezember 2026), Suchworte ohne `AND`: Justiz ‚FSVG Ziviltechniker Pensionsfonds‘ und ‚§ 20d FSVG‘ je 2
(10 ObS 18/23d, 10 ObS 71/18s); VwGH ‚FSVG Pensionsfonds‘ 4, VfGH 1, BVwG 17, LVwG 7 Treffer (die übrigen sind nicht gelesen).
Gelesen:

* **OGH 21. 2. 2023, 10 ObS 18/23d** (`ECLI:AT:OGH0002:2023:010OBS00018.23D.0221.000`, außerordentliche Revision zurückgewiesen):
  Für eine Besondere Pensionsleistung bei Anwartschaften (§ 20d) braucht es seit 1. Jänner 2014 einen Antrag; der OGH zu dieser
  Frage: »Im Bereich des GSVG gilt das Antragsprinzip (§ 361 Abs 1 Z 1 ASVG iVm § 194 GSVG), sodass eine Leistungsgewährung auch insofern nur aufgrund eines Antrags zulässig war« (`ECLI:AT:OGH0002:2023:010OBS00018.23D.0221.000`, Rz 19). Zum Anfall
  gibt er § 35 Abs 1 des Überleitungsstatuts wieder: Stichtag ist der Tag der Antragstellung, wenn er ein Monatserster ist, sonst
  der folgende Monatserste. Darum heißen die Anspruchsfunktionen `alterspensionAufAntrag` und `buAufAntrag`; ohne Antrag wird nichts
  ausgezahlt, und den Anfall rechnet das Modell nicht.
* **OGH 19. 12. 2018, 10 ObS 71/18s** (`ECLI:AT:OGH0002:2018:010OBS00071.18S.1219.000`): Die im Pensionsfonds erworbenen Zeiten zählen nur für die in
  § 33 Abs 3 abschließend aufgezählten Voraussetzungen, nicht für die Höhe der Pension oder die Kontoerstgutschrift
  (`zeitGilt`, Zweck `sonstiger`).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Wartezeit bei Berufsunfähigkeit (`bu_wartezeit_grenze`):** Tritt die Erwerbsunfähigkeit nach dem 50. Geburtstag ein,
  braucht es 96 erworbene Beitragsmonate, außer die Wartezeit entfällt nach § 120 Abs 2 GSVG (Lesart). Für den Eintritt
  davor gelten die Voraussetzungen der Erwerbsunfähigkeitspension nach dem GSVG samt dessen Wartezeit.
* **Späterer Feststellungsbescheid (`fsvg_beginn_beispiele`, `beginn_nie_vor_februar_2014`):** Wird der Bescheid erst nach dem
  1. Februar 2014 erlassen, weil seine Voraussetzungen erst später erfüllt waren, beginnt die Leistung am Monatsersten
  nach der Bescheiderlassung; vor dem 1. Februar 2014 beginnt sie nie.
* **Witwen- und Witwerpension (`witwenpension_beispiel`):** Der Hundertsatz ist einheitlich 60, abweichend von § 145 Abs 2
  GSVG; sie ist nie höher als ihre Bemessung (`hinterbliebene_hoechstens_bemessung`).

**Antrag:** Die laufenden Leistungen nach § 20c werden ohne neuen Antrag übergeleitet (Wortlaut); die Entscheidung 10 ObS 18/23d
betrifft die Anwartschaften nach § 20d. Ob Hinterbliebene nach § 20e einen Antrag brauchen, prüft das Modell nicht.

**Annahmen:** (1) Beträge sind Cent; die Rundung regelt das Gesetz nicht, das Modell rundet ab (Lesart). (2) Alter in
vollendeten Monaten am jeweils maßgeblichen Tag; der Geburtstag wird nicht berechnet. (3) Ob eine Anwartschaft oder
Leistung bestanden hat und was der Feststellungsbescheid ausweist, sind Eingaben.

## Nicht modelliert

* Die Anwendung der GSVG-Bestimmungen über Bezug und Anpassung (§ 20c Z 2) und über die Leistungsermittlung (§ 20d), samt
  den Ausnahmen der §§ 143, 144, 145 Abs 6a und 149 GSVG.
* Die Höhe der Alterspension aus dem Feststellungsbescheid (§ 20c Z 1, § 20d Z 1 lit b bis e) und die Anrechnung nach
  § 29 Abs 5 des Statuts.
* @nicht-modelliert 10008423/p20c/z1: Höhe: der Betrag steht im Feststellungsbescheid, keine eigene Rechnung.
* @nicht-modelliert 10008423/p20c/z2: Verweis auf die Bezugs- und Anpassungsbestimmungen des GSVG.
* @nicht-modelliert 10008423/p20d/z1/satz1: Einleitung: Bestehen und Höhe ergeben sich aus dem Feststellungsbescheid (Eingabe).
* @nicht-modelliert 10008423/p20d/z1/lita: Art der Leistung, aus dem Bescheid.
* @nicht-modelliert 10008423/p20d/z1/litb: Leistungshöhe aus dem Bescheid.
* @nicht-modelliert 10008423/p20d/z1/litc: Alter zum Stichtag (Eingabe der Ermittlung).
* @nicht-modelliert 10008423/p20d/z1/litd: Verminderung laut Bescheid.
* @nicht-modelliert 10008423/p20d/z1/lite: Veränderung laut Bescheid.
* @nicht-modelliert 10008423/p20d/z1/litg: Aufwertung nach § 20f.
* @nicht-modelliert 10008423/p33/abs3/s1: Anwendung der §§ 119 und 119a Abs 2 GSVG.
* @nicht-modelliert 10008423/p20f/t1: Aufwertung nach § 30 des Statuts der Wohlfahrtseinrichtungen (nicht im RIS).
* @nicht-modelliert 10008423/p33/abs1: Inkrafttreten, im Kopf berücksichtigt.
* @nicht-modelliert 10008423/p33/abs2: Außerkrafttreten des § 20b.
* @nicht-modelliert 10008423/p33/abs10: Befugnis zur Aufrechnung von Beitragsrückständen nach § 71 GSVG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20c bis 20f, 33 FSVG | `bu_wartezeit_grenze`, `beginn_nie_vor_februar_2014`, `zeiten_nur_alterspension_zaehlen_nicht`

namespace AustrianLawLean.FSVG.Pensionsfonds

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 20c und § 20d: „ab 1. Februar 2014“. -/
def leistungsbeginn : Datum := ⟨2014, 2, 1⟩

/-! ## § 20c und § 33 Abs 8, 9: laufende Leistungen -/

/-- § 20c Z 1 mit § 33 Abs 9: Ab wann gebührt die Besondere Pensionsleistung statt der laufenden Leistung des
    Pensionsfonds? Grundsatz: 1. Februar 2014. Waren die Voraussetzungen für den Feststellungsbescheid nach § 36 des
    Statuts erst danach erfüllt **und** wurde er aus diesem Grund erst später erlassen (`bescheidSpaeter`), dann ab dem
    der Bescheiderlassung folgenden Monatsersten.
    @key 10008423/p20c/t1
    @key 10008423/p33/abs9 -/
def beginn (bescheidSpaeter : Bool) (bescheidTag : Datum) : Datum :=
  if bescheidSpaeter && Datum.lt leistungsbeginn bescheidTag then FSVG.Beitrag.folgemonatserster bescheidTag
  else leistungsbeginn

/-- § 33 Abs 9, Beispiele: Bescheid am 15. März 2014 → ab 1. April 2014; Bescheid am 1. März 2014 → ebenfalls erst ab
    dem **folgenden** Monatsersten, 1. April 2014; ohne späte Erfüllung bleibt es beim 1. Februar 2014. -/
theorem fsvg_beginn_beispiele :
    beginn true ⟨2014, 3, 15⟩ = ⟨2014, 4, 1⟩ ∧ beginn true ⟨2014, 3, 1⟩ = ⟨2014, 4, 1⟩ ∧
    beginn false ⟨2014, 3, 15⟩ = leistungsbeginn ∧ beginn true ⟨2014, 1, 15⟩ = leistungsbeginn := by
  decide +kernel

/-- § 33 Abs 9: Die Leistung beginnt nie vor dem 1. Februar 2014, gleich wann der Bescheid erlassen wurde (für jeden
    Bescheidtag mit gültigem Monat). -/
theorem beginn_nie_vor_februar_2014 (spaet : Bool) (t : Datum) (h1 : 1 ≤ t.monat) (h2 : t.monat ≤ 12) :
    Datum.le leistungsbeginn (beginn spaet t) = true := by
  unfold beginn
  split
  · rename_i h
    simp only [Bool.and_eq_true] at h
    obtain ⟨_, hlt⟩ := h
    simp [Datum.lt, leistungsbeginn] at hlt
    have h' : 2014 < t.jahr ∨ (2014 = t.jahr ∧ (2 < t.monat ∨ (2 = t.monat ∧ 1 < t.tag))) := by
      rcases hlt with h | ⟨e, h | ⟨e', h⟩⟩
      · exact Or.inl (of_decide_eq_true h)
      · exact Or.inr ⟨e, Or.inl (of_decide_eq_true h)⟩
      · exact Or.inr ⟨e, Or.inr ⟨e', of_decide_eq_true h⟩⟩
    simp only [Datum.le, leistungsbeginn, FSVG.Beitrag.folgemonatserster]
    split <;> simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] <;> omega
  · decide

example : Datum.le leistungsbeginn (beginn true ⟨2015, 12, 20⟩) = true :=
  beginn_nie_vor_februar_2014 true ⟨2015, 12, 20⟩ (by decide) (by decide)

/-- § 33 Abs 8: Die übernommenen Leistungen nach § 20c sind erstmals mit 1. Jänner 2015 anzupassen. Ergebnis: Schließt
    Abs 8 eine Anpassung zum Tag `tag` nicht mehr aus? (Ob und wie angepasst wird, sagen die GSVG-Regeln.)
    @key 10008423/p33/abs8 -/
def anpassungAb2015 (tag : Datum) : Bool := Datum.le ⟨2015, 1, 1⟩ tag

/-- § 33 Abs 8, beide Seiten der Grenze. -/
theorem fsvg_anpassung_grenze : anpassungAb2015 ⟨2014, 12, 31⟩ = false ∧ anpassungAb2015 ⟨2015, 1, 1⟩ = true := by
  decide

/-- § 33 Abs 7: Wer im Jänner 2014 eine Leistung des Pensionsfonds bezog und am 31. Jänner 2014 noch Anspruch hatte,
    erhält anstelle des verhältnismäßigen Teiles (§ 68 Abs 1 lit b GSVG) für den Monat des Wegfalls eine
    Vorschusszahlung in der Höhe der im Jänner 2014 ausgezahlten Leistung, auszuzahlen am 1. Februar 2014. Ergebnis:
    Betrag in Cent und Auszahlungstag, sonst `none`.
    @key 10008423/p33/abs7 -/
def vorschuss (bezogImJaenner anspruchAm31 : Bool) (jaennerCent : Nat) : Option (Nat × Datum) :=
  if bezogImJaenner && anspruchAm31 then some (jaennerCent, leistungsbeginn) else none

/-- § 33 Abs 7, Beispiele für alle Ausgänge. -/
theorem fsvg_vorschuss_beispiele :
    vorschuss true true 120000 = some (120000, ⟨2014, 2, 1⟩) ∧ vorschuss true false 120000 = none ∧
    vorschuss false true 120000 = none := by decide

/-! ## § 20d: Anwartschaften -/

/-- § 20d Z 2 lit a: Anspruch auf Alterspension als Besondere Pensionsleistung; ausgezahlt wird nur auf Antrag (OGH 10 ObS 18/23d).
    Voraussetzung: Anwartschaft am 31. Dezember 2012 und das im Feststellungsbescheid festgestellte frühestmögliche Anfallsalter
    vollendet (in vollendeten Monaten). `none` für
    Stichtage vor dem 1. Februar 2014 (dort galt das Statut des Pensionsfonds).
    @key 10008423/p20d/t1
    @key 10008423/p20d/z2 -/
def alterspensionAufAntrag (anwartschaft : Bool) (alterMonate anfallsalterMonate : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag leistungsbeginn then none
  else some (anwartschaft && decide (anfallsalterMonate ≤ alterMonate))

/-- § 20d Z 2 lit a, Beispiele: mit 65 Jahren (780 Monate) bei Anfallsalter 65 Jahre ja, einen Monat früher nein, ohne
    Anwartschaft nein, vor dem 1. Februar 2014 keine Antwort. -/
theorem fsvg_alterspension_beispiele :
    alterspensionAufAntrag true 780 780 ⟨2026, 1, 1⟩ = some true ∧ alterspensionAufAntrag true 779 780 ⟨2026, 1, 1⟩ = some false ∧
    alterspensionAufAntrag false 800 780 ⟨2026, 1, 1⟩ = some false ∧ alterspensionAufAntrag true 780 780 ⟨2014, 2, 1⟩ = some true ∧
    alterspensionAufAntrag true 780 780 ⟨2014, 1, 31⟩ = none := by decide

/-- § 20d Z 2 lit a: Wer das Anfallsalter erreicht hat, behält den Anspruch bei höherem Alter (für jeden Stichtag). -/
theorem fsvg_alterspension_monoton (a : Bool) (x y f : Nat) (s : Datum) (h : x ≤ y)
    (hx : alterspensionAufAntrag a x f s = some true) : alterspensionAufAntrag a y f s = some true := by
  unfold alterspensionAufAntrag at hx ⊢
  split at hx
  · contradiction
  · rename_i hs
    rw [ite_eq_right hs]
    simp only [Option.some.injEq, Bool.and_eq_true, decide_eq_true_eq] at hx ⊢
    exact ⟨hx.1, by omega⟩

example : alterspensionAufAntrag true 800 780 ⟨2026, 1, 1⟩ = some true :=
  fsvg_alterspension_monoton true 780 800 780 ⟨2026, 1, 1⟩ (by decide) (by decide)

/-- § 20d Z 2 lit b: Anspruch auf Berufsunfähigkeitspension als Besondere Pensionsleistung; ausgezahlt wird nur auf Antrag
    (OGH 10 ObS 18/23d). Sie setzt eine Anwartschaft voraus und die
    Anspruchsvoraussetzungen der Erwerbsunfähigkeitspension nach dem GSVG (`gsvg`). Der „wobei“-Satz ändert nur eines:
    Tritt die Erwerbsunfähigkeit nach Vollendung des 50. Lebensjahres ein (`alterMonate` ≥ 600, Lesart: am Tag der
    Vollendung zählt schon), ist die Wartezeit 96 erworbene Beitragsmonate. Darunter gelten die Voraussetzungen des GSVG
    samt dessen Wartezeit (in `gsvg` enthalten); ab 600 Monaten Alter ist in `gsvg` die Wartezeit nicht mitgemeint. Ob die
    Wartezeit entfällt (§ 120 Abs 2 GSVG, etwa Folge eines Arbeitsunfalls oder einer Berufskrankheit), ist `entfaellt`
    (**Lesart:** der Entfall gilt auch für die 96 Monate). `none` für Stichtage vor dem 1. Februar 2014 (dort galt das
    Statut des Pensionsfonds).
    @key 10008423/p20d/z2 -/
def buAufAntrag (anwartschaft : Bool) (gsvg : Wertung) (alterMonate beitragsmonate : Nat) (stichtag : Datum)
    (entfaellt : Wertung := .offen) : Option Wertung :=
  if Datum.lt stichtag leistungsbeginn then none
  else some (
    if !anwartschaft then .nein
    else if 600 ≤ alterMonate ∧ beitragsmonate < 96 then Wertung.und entfaellt gsvg
    else gsvg)

/-- § 20d Z 2 lit b, beide Seiten der Grenzen: mit 50 Jahren (600 Monate) und 95 Beitragsmonaten ohne Entfall der
    Wartezeit nein, mit 96 ja; mit Entfall auch bei 0 Monaten ja; ist der Entfall offen, bleibt es offen; mit 599 Monaten
    Alter entscheiden allein die GSVG-Voraussetzungen. -/
theorem bu_wartezeit_grenze :
    buAufAntrag true .ja 600 95 ⟨2026, 1, 1⟩ .nein = some .nein ∧ buAufAntrag true .ja 600 96 ⟨2026, 1, 1⟩ .nein = some .ja ∧
    buAufAntrag true .ja 600 0 ⟨2026, 1, 1⟩ .ja = some .ja ∧ buAufAntrag true .ja 600 95 ⟨2026, 1, 1⟩ = some .offen ∧
    buAufAntrag true .ja 599 0 ⟨2026, 1, 1⟩ .nein = some .ja ∧ buAufAntrag true .nein 599 200 ⟨2026, 1, 1⟩ = some .nein ∧
    buAufAntrag false .ja 600 200 ⟨2026, 1, 1⟩ = some .nein ∧ buAufAntrag true .offen 600 96 ⟨2026, 1, 1⟩ = some .offen ∧
    buAufAntrag true .ja 600 96 ⟨2014, 2, 1⟩ = some .ja ∧ buAufAntrag true .ja 600 96 ⟨2014, 1, 31⟩ = none := by decide


/-- § 20d Z 2 lit b: Ohne Anwartschaft gibt es die Besondere Pensionsleistung in keinem Fall (für alle Eingaben). -/
theorem bu_ohne_anwartschaft (g e : Wertung) (a m : Nat) (s : Datum) (h : Datum.lt s leistungsbeginn = false) :
    buAufAntrag false g a m s e = some .nein := by
  simp [buAufAntrag, h]

example : buAufAntrag false .ja 700 300 ⟨2026, 1, 1⟩ .ja = some .nein :=
  bu_ohne_anwartschaft .ja .ja 700 300 _ (by decide)

/-- § 20d Z 1 lit f: Die im Bescheid ausgewiesene Mindestpension bei Berufsunfähigkeit kommt nur in Betracht, wenn ein
    Anspruch auf die Berufsunfähigkeitspension besteht (`anspruch`, siehe `buAufAntrag`) und die Berufsbefugnis als Ziviltechniker
    zum Stichtag aufrecht ist. Ergebnis: der ausgewiesene Betrag in Cent **vor** der Anrechnung nach § 29 Abs 5 des
    Statuts (nicht gerechnet), `none`, wenn eine Voraussetzung fehlt oder der Bescheid keine ausweist.
    @key 10008423/p20d/z1/litf -/
def mindestpensionVorAnrechnung (anspruch : Bool) (bescheid : Option Nat) (befugnisAufrecht : Bool) : Option Nat :=
  if anspruch && befugnisAufrecht then bescheid else none

/-- § 20d Z 1 lit f, Beispiele. -/
theorem mindestpension_beispiele :
    mindestpensionVorAnrechnung true (some 90000) true = some 90000 ∧
    mindestpensionVorAnrechnung true (some 90000) false = none ∧
    mindestpensionVorAnrechnung false (some 90000) true = none ∧
    mindestpensionVorAnrechnung true none true = none := by decide

/-! ## § 20e: Hinterbliebene -/

/-- § 20e Satz 1: Anspruch auf eine Besondere Hinterbliebenenpensionsleistung haben Hinterbliebene (§§ 136 bis 138 GSVG,
    `hinterbliebene`) einer anspruchsberechtigten Person nach § 20c oder einer anwartschaftsberechtigten nach § 20d.
    @key 10008423/p20e/t1/satz1 -/
def hinterbliebenenAnspruch (hinterbliebene anspruch20c anwartschaft20d : Bool) : Bool :=
  hinterbliebene && (anspruch20c || anwartschaft20d)

/-- § 20e Satz 1, Beispiele. -/
theorem hinterbliebenenAnspruch_beispiele :
    hinterbliebenenAnspruch true true false = true ∧ hinterbliebenenAnspruch true false true = true ∧
    hinterbliebenenAnspruch true false false = false ∧ hinterbliebenenAnspruch false true true = false := by decide

/-- § 20e Satz 2: Die Witwen(Witwer)pension wird mit einheitlich 60 Hundertsätzen aus der Bemessung des
    Feststellungsbescheids berechnet (Cent, abgerundet: Lesart).
    @key 10008423/p20e/t1/satz2 -/
def witwenpension (bemessungCent : Nat) : Nat := bemessungCent * 60 / 100

/-- § 20e: Beispiel: aus 2 000,00 Euro Bemessung 1 200,00 Euro. -/
theorem witwenpension_beispiel : witwenpension 200000 = 120000 := by decide

/-- § 20e: Die Witwen(Witwer)pension ist nie höher als die Bemessung, aus der sie gerechnet wird. -/
theorem hinterbliebene_hoechstens_bemessung (b : Nat) : witwenpension b ≤ b := by
  unfold witwenpension
  omega

example : witwenpension 333333 ≤ 333333 := hinterbliebene_hoechstens_bemessung 333333

/-! ## § 33 Abs 3: Versicherungszeiten aus dem Feststellungsbescheid -/

/-- Art der im Feststellungsbescheid festgestellten Versicherungszeit. -/
inductive Zeitart where
  /-- Auf Grund einer Beitragsverpflichtung. -/
  | verpflichtung
  /-- Auf Grund freiwilliger Beitragsleistung. -/
  | freiwillig
  deriving DecidableEq, Repr

/-- Wofür die übernommene Zeit gelten soll: die sechs Zwecke der Z 1 bis 6, sonst etwas anderes. -/
inductive Zweck where
  /-- Z 1: Mindestversicherungszeit nach § 4 Abs 1 APG. -/
  | mindestversicherungszeit
  /-- Z 2: Wartezeit nach § 120 Abs 3 bis 6 GSVG. -/
  | wartezeit
  /-- Z 3: Korridor- und Schwerarbeitspension. -/
  | korridorSchwerarbeit
  /-- Z 4: vorzeitige Alterspension bei langer Versicherungsdauer. -/
  | langeVersicherungsdauer
  /-- Z 5: Erwerbsunfähigkeitspension. -/
  | erwerbsunfaehigkeit
  /-- Z 6: Leistungszugehörigkeit nach § 129 GSVG. -/
  | leistungszugehoerigkeit
  /-- Ein anderer Zweck, etwa die Höhe der Pension. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Als welche Beitragszeit die übernommene Zeit gilt. -/
inductive Geltung where
  /-- Beitragszeit der Pflichtversicherung nach dem FSVG. -/
  | pflicht
  /-- Beitragszeit einer freiwilligen Versicherung nach dem FSVG. -/
  | freiwillige
  /-- Zählt für diesen Zweck nicht nach Abs 3: Alterspensionsbezieher nach § 20c oder ein Zweck, den Abs 3 nicht nennt. -/
  | keineNachAbs3
  deriving DecidableEq, Repr

/-- § 33 Abs 3: Gilt eine im Feststellungsbescheid festgestellte Zeit als Beitragszeit für den Zweck? Wer ausschließlich
    eine Alterspension als Besondere Pensionsleistung nach § 20c bezieht, ist ausgenommen. Die sechs Zwecke der Z 1 bis 6 sind
    abschließend (OGH 10 ObS 71/18s); für andere Zwecke zählen die Zeiten nach Abs 3 nicht.
    @key 10008423/p33/abs3 -/
def zeitGilt (nurAlterspension20c : Bool) (art : Zeitart) (zweck : Zweck) : Geltung :=
  if nurAlterspension20c || zweck == .sonstiger then .keineNachAbs3
  else match art with
    | .verpflichtung => .pflicht
    | .freiwillig => .freiwillige

/-- § 33 Abs 3, Beispiele für jeden Ausgang. -/
theorem zeitGilt_beispiele :
    zeitGilt false .verpflichtung .wartezeit = .pflicht ∧
    zeitGilt false .freiwillig .erwerbsunfaehigkeit = .freiwillige ∧
    zeitGilt true .verpflichtung .wartezeit = .keineNachAbs3 ∧
    zeitGilt false .verpflichtung .sonstiger = .keineNachAbs3 ∧ zeitGilt false .freiwillig .sonstiger = .keineNachAbs3 := by decide

/-- § 33 Abs 3: Für die Bezieher ausschließlich einer Alterspension nach § 20c zählen die Zeiten für keinen Zweck (für jede
    Art und jeden Zweck). -/
theorem zeiten_nur_alterspension_zaehlen_nicht (art : Zeitart) (zweck : Zweck) :
    zeitGilt true art zweck = .keineNachAbs3 := by simp [zeitGilt]

example : zeitGilt true .freiwillig .mindestversicherungszeit = .keineNachAbs3 :=
  zeiten_nur_alterspension_zaehlen_nicht .freiwillig .mindestversicherungszeit

end AustrianLawLean.FSVG.Pensionsfonds
