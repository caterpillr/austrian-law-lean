import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Berufspflichten der Gesundheitspsychologinnen und Klinischen Psychologinnen (§§ 32 bis 37 und 39 PlG 2013)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. BGBl. I Nr. 182/2013 (PlG 2013), Gesetzesnummer 20008552.
Dokumentnummern: § 32 `NOR40261878`, § 32a `NOR40261897`, § 33 `NOR40155219`, § 35 `NOR40205109`, § 36
`NOR40205110`, § 37 `NOR40261900`, § 39 `NOR40161770`. Historisch: § 37 bis 31. 12. 2024
`NOR40261879`.

## Geltungsbeginn

§ 32a und die geltende Fassung des § 37 (Abs 5 Z 1) gelten seit 1. 1. 2025 (§ 50 Abs 4 Z 9); für frühere Tage
geben die Funktionen dazu `offen`. §§ 35 und 36 gelten in der Fassung ab 25. 5. bzw. 1. 7. 2018, §§ 33, 39 seit
1. 7. 2014 (§ 39 schon seit 25. 10. 2013).

## Wortlaut (Auszug)

* **§ 32 Abs 3:** „Berufsangehörige dürfen eine Person nur mit deren Einwilligung oder der Einwilligung
  (Zustimmung) deren gesetzlichen Vertreters (Vertreterin) behandeln, beraten oder diagnostizieren.“
* **§ 33 Abs 1 (Auszug):** „insgesamt zumindest im Ausmaß von 150 Einheiten innerhalb eines Zeitraumes von fünf
  Jahren“
* **§ 35 Abs 3 Satz 1:** „Die Dokumentation ist mindestens zehn Jahre aufzubewahren.“
* **§ 37 Abs 2:** „Eine Entbindung von der Verschwiegenheitspflicht, insbesondere zum Zweck einer Zeugenaussage
  vor einem Gericht oder einer Verwaltungsbehörde, ist als höchstpersönliches Recht nur durch die (den)
  entscheidungsfähige(n) Patientin (Patienten) zulässig.“
* **§ 39 Abs 2 Z 1 (Auszug):** „die Mindestversicherungssumme hat für jeden Versicherungsfall zur Deckung der aus
  der gesundheitspsychologischen und/oder klinisch-psychologischen Berufsausübung entstehenden
  Schadenersatzansprüche eine Million Euro zu betragen.“

## Lesarten

* **Beginn der zehn Jahre (§ 35 Abs 3):** Der Text nennt kein Ereignis. Das Modell rechnet `ja` bis zehn Jahre nach
  der Maßnahme, `nein` erst zehn Jahre nach dem Ende der Behandlung, dazwischen `offen`. Für Maßnahmen vor dem
  1. 7. 2014 (Psychologengesetz BGBl. Nr. 360/1990, nicht gelesen) ist das Ergebnis `offen`.
* **Fünf Jahre Fortbildung (§ 33 Abs 1):** ‚Innerhalb eines Zeitraumes von fünf Jahren‘ rechnet das Modell für ein
  vom Aufrufer gewähltes Fünfjahresfenster; ob rollierend oder in festen Blöcken, sagt der Text nicht.
* **Nur Telefon, ohne Bild (§ 32a):** Der Text nennt neben dem IT-gestützten Weg auch den fernmündlichen, verlangt aber
  ‚jeweils‘ Ton und Bild. Entweder braucht auch das Telefonat ein Bild, oder ‚jeweils‘ verteilt Ton und Bild auf die
  beiden Wege, und beim Telefon genügt der Ton. Das Modell lässt das reine Telefonat `offen` (`nur_telefon_lesarten`).
  Die Erläuterungen (ErläutRV 2503 BlgNR 27. GP, Zu § 27a Musiktherapiegesetz, § 32a Psychologengesetz 2013, und zum
  Vorbild Zu § 39 PThG 2024) sagen zum Telefonat ohne Bild nichts.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 37 Abs 3 Z 1 nennt im RIS-Text die ‚Anzeigepflicht gemäß § Abs. 4‘, ohne Paragraphennummer. Gemeint ist nach dem
  Zusammenhang Abs 4 desselben Paragraphen; das Modell liest es so.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Justiz zu den §§ 35 und 37, 47 PlG 2013; VwGH, VfGH und Landesverwaltungsgerichte, Suchwort
‚PlG 2013‘ und ‚PsychologenG 2013‘): zu den hier modellierten Bestimmungen keine Entscheidung, die eine Lesart trägt oder widerlegt.

## Befunde

* **Gefahr geht dem Willen vor (`gefahr_schlaegt_willen`):** Bei unmittelbarer Gefahr ändert ein entgegenstehender Wille nichts an der
  Anzeigepflicht.

## Nicht modelliert

* Die Inhalte der Dokumentation (§ 35 Abs 1 Z 1 bis 11) und der Aufklärung (§ 34), die Hilfspersonen und die
  persönliche Berufsausübung (§ 32 Abs 1, 2, 4), Qualitätsberichterstattung (Abs 7), Auskunft an Kostenträger
  (§ 36 Abs 3), die Mitteilung an die Kinder- und Jugendhilfe (§ 37 B-KJHG 2013).
* Werbebeschränkung und Provisionsverbot (§ 38): Verbote mit Nichtigkeitsfolge ohne weitere Voraussetzung.
* Die direkte Klage gegen den Versicherer (§ 39 Abs 5) und die Meldepflichten der Versicherer (Abs 3).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 32, 32a, 33, 35 bis 37, 39 Psychologengesetz 2013 | `keine_entbindung_durch_vertreter`, `anzeige_entfaellt_bei_willen`, `gefahr_schlaegt_willen`

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.PsychG.Berufspflichten

/-- Tag des Inkrafttretens der Fassung BGBl. I Nr. 49/2024. -/
def inkraft2025 : Datum := ⟨2025, 1, 1⟩

/-- § 32 Abs 3: Behandlung, Beratung oder Diagnostik nur mit Einwilligung der Person oder Einwilligung
(Zustimmung) der gesetzlichen Vertretung. Wessen Einwilligung zählt, richtet sich nach der Entscheidungsfähigkeit;
passt die vorhandene Einwilligung nicht dazu, ist das Ergebnis `offen` (der Satz selbst sagt es nicht). -/
def behandlungZulaessig (entscheidungsfaehig einwilligungPerson einwilligungVertreter : Bool) : Wertung :=
  if !einwilligungPerson && !einwilligungVertreter then .nein
  else if (entscheidungsfaehig && einwilligungPerson) || (!entscheidungsfaehig && einwilligungVertreter) then .ja
  else .offen

/-- Ohne jede Einwilligung nie; die Vertretung allein überstimmt eine entscheidungsfähige Person nicht sicher. -/
example : behandlungZulaessig true false false = .nein ∧ behandlungZulaessig true true false = .ja ∧
    behandlungZulaessig false false true = .ja ∧ behandlungZulaessig true false true = .offen ∧
    behandlungZulaessig false true false = .offen := by decide

/-- § 32a: Online-Ausübung nur bei fachlich oder örtlich begründeter Notwendigkeit, im Einvernehmen, synchron mit
Audio und Video und unter Einhaltung der Berufspflichten, der Verschwiegenheit und der Barrierefreiheit (Wertung).
Die Begründung der Notwendigkeit ist zu dokumentieren (Abs 2): Die Dokumentation ist eine eigene Pflicht und keine
Bedingung der Zulässigkeit. `synchronAudioVideo` ist beim reinen Telefonat `offen` (Lesarten siehe Kopf), bei E-Mail
oder Chat `nein`. -/
def onlineZulaessig (stichtag : Datum) (notwendig : Wertung) (einvernehmen : Bool)
    (synchronAudioVideo pflichtenGewahrt : Wertung) : Wertung :=
  if Datum.lt stichtag inkraft2025 then .offen
  else Wertung.und (Wertung.und (Wertung.ofBool einvernehmen) synchronAudioVideo) (Wertung.und notwendig pflichtenGewahrt)

/-- Nicht synchron oder ohne Ton und Bild (etwa per E-Mail): nicht zulässig, egal wie die Wertungen ausfallen. -/
theorem asynchron_nein_plg (s : Datum) (hs : Datum.lt s inkraft2025 = false) (n p : Wertung) (e : Bool) :
    onlineZulaessig s n e .nein p = .nein := by
  unfold onlineZulaessig; rw [hs]; cases e <;> cases n <;> cases p <;> rfl

/-- Ein reines Telefonat, sonst alles erfüllt: Das Ergebnis hängt allein an der Lesart des § 32a Abs 1. Ohne
Einvernehmen ist es jedenfalls unzulässig. -/
theorem nur_telefon_lesarten :
    onlineZulaessig ⟨2026, 6, 1⟩ .ja true .offen .ja = .offen ∧ onlineZulaessig ⟨2026, 6, 1⟩ .ja true .ja .ja = .ja ∧
    onlineZulaessig ⟨2026, 6, 1⟩ .ja true .nein .ja = .nein ∧ onlineZulaessig ⟨2026, 6, 1⟩ .ja false .offen .ja = .nein ∧
    onlineZulaessig ⟨2024, 12, 31⟩ .ja true .ja .ja = .offen := by decide

/-- § 33 Abs 1: mindestens 150 Einheiten Fortbildung und Supervision in fünf Jahren, für in die Liste
Eingetragene. `einheitenImFenster` zählt ein abgelaufenes Fünfjahresfenster; vorher ist noch nichts verletzt.
`none`, wenn die Person nicht eingetragen ist (keine Pflicht). -/
def fortbildungErfuellt (eingetragen : Bool) (einheitenImFenster : Nat) : Option Bool :=
  if eingetragen then some (decide (150 ≤ einheitenImFenster)) else none

/-- 149 reicht nicht, 150 reicht; ohne Eintragung besteht keine Pflicht. -/
example : fortbildungErfuellt true 149 = some false ∧ fortbildungErfuellt true 150 = some true ∧
    fortbildungErfuellt false 0 = none := by decide

/-- § 35 Abs 3: Aufbewahrungspflicht am Tag `heute` für eine Maßnahme am Tag `massnahme`, deren Behandlung am Tag
`behandlungsende` endete (Lesarten zum Beginn siehe Kopf). Maßnahmen vor dem 1. 7. 2014, ein Tag vor der Maßnahme und ein
Behandlungsende vor der Maßnahme (unmögliche Eingaben): `offen`. -/
def aufbewahren (massnahme behandlungsende heute : Datum) : Wertung :=
  if Datum.lt massnahme ⟨2014, 7, 1⟩ || Datum.lt heute massnahme || Datum.lt behandlungsende massnahme then .offen
  else if Datum.le heute (massnahme.plusJahre 10) then .ja
  else if Datum.lt (behandlungsende.plusJahre 10) heute then .nein
  else .offen

/-- Maßnahme 2016, Behandlung bis 2018: 2026 noch `ja`, 2027 `offen`, ab 2. 3. 2028 `nein`; Maßnahme vor dem 1. 7. 2014 `offen`. -/
example :
    aufbewahren ⟨2016, 3, 1⟩ ⟨2018, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    aufbewahren ⟨2016, 3, 1⟩ ⟨2018, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    aufbewahren ⟨2016, 3, 1⟩ ⟨2018, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen ∧
    aufbewahren ⟨2016, 3, 1⟩ ⟨2018, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein ∧
    aufbewahren ⟨2014, 6, 30⟩ ⟨2014, 6, 30⟩ ⟨2020, 1, 1⟩ = .offen ∧
    aufbewahren ⟨2014, 7, 1⟩ ⟨2014, 7, 1⟩ ⟨2020, 1, 1⟩ = .ja ∧
    aufbewahren ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ ⟨2016, 2, 29⟩ = .offen ∧
    aufbewahren ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ = .ja ∧
    aufbewahren ⟨2026, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2037, 1, 1⟩ = .offen ∧
    aufbewahren ⟨2016, 3, 1⟩ ⟨2016, 2, 29⟩ ⟨2016, 3, 1⟩ = .offen := by decide

/-- § 35 Abs 4: Wer beim Tod die Dokumentation außerhalb von Einrichtungen Tätiger übernimmt: die rechtzeitig
schriftlich benannte Person außerhalb einer Einrichtung, die schriftlich eingewilligt hat, sonst ein vom
Bundesministerium bestimmter Dritter. -/
inductive Uebernehmer where
  | benannte
  | vomMinisteriumBestimmt
  deriving DecidableEq, Repr

/-- § 35 Abs 4 Z 1 und 2. -/
def uebernehmer (benannt ausserhalbEinrichtung eingewilligt : Bool) : Uebernehmer :=
  if benannt && ausserhalbEinrichtung && eingewilligt then .benannte else .vomMinisteriumBestimmt

/-- Ohne Einwilligung der benannten Person bestimmt das Ministerium. -/
example : uebernehmer true true false = .vomMinisteriumBestimmt ∧ uebernehmer true true true = .benannte := by decide

/-- § 36: Wer Auskunft verlangt. -/
inductive Anfragender where
  | patient
  /-- Gesetzliche Vertretung oder von der Person als auskunftsberechtigt Benannte (Abs 2). -/
  | vertreterOderBenannte
  | sonstige
  deriving DecidableEq, Repr

/-- § 36 Abs 1 und 2: Die Patientin erhält alle Auskünfte über die Leistungen; Vertretung und Benannte nur,
soweit das Vertrauensverhältnis nicht gefährdet wird. Abs 3 (Kostenträger) ist nicht modelliert, `sonstige`
bedeutet: nicht nach Abs 1 oder 2. -/
def auskunft (wer : Anfragender) (gefaehrdetVertrauen : Wertung) : Option Wertung :=
  match wer with
  | .patient => some .ja
  | .vertreterOderBenannte => some (Wertung.nicht gefaehrdetVertrauen)
  | .sonstige => none

/-- Die Patientin erhält Auskunft auch bei gefährdetem Vertrauen (Abs 1 hat keinen Vorbehalt). -/
example : auskunft .patient .ja = some .ja ∧ auskunft .vertreterOderBenannte .ja = some .nein ∧
    auskunft .sonstige .nein = none := by decide

/-- § 35 Abs 2: Einsicht in die Dokumentation und Abschriften (gegen Kostenersatz) erhalten Patientin und
gesetzliche Vertretung nur, soweit das Vertrauensverhältnis nicht gefährdet wird, anders als bei der Auskunft nach
§ 36 Abs 1. `none`: nicht nach § 35 Abs 2. Ein Auskunftsrecht nach Art 15 DSGVO ist nicht geprüft. -/
def einsicht (wer : Anfragender) (istGesetzlicheVertretung : Bool) (gefaehrdetVertrauen : Wertung) : Option Wertung :=
  match wer with
  | .patient => some (Wertung.nicht gefaehrdetVertrauen)
  | .vertreterOderBenannte => if istGesetzlicheVertretung then some (Wertung.nicht gefaehrdetVertrauen) else none
  | .sonstige => none

/-- Gefährdet die Einsicht das Vertrauen, erhält auch die Patientin sie nicht; bloß Benannte fallen nicht darunter. -/
example : einsicht .patient false .ja = some .nein ∧ einsicht .patient false .nein = some .ja ∧
    einsicht .vertreterOderBenannte false .nein = none := by decide

/-- § 37 Abs 2: Entbinden kann nur die entscheidungsfähige Patientin selbst. -/
def entbindungWirksam (durchPatient entscheidungsfaehig : Bool) : Bool :=
  durchPatient && entscheidungsfaehig

/-- Weder die Vertretung noch Angehörige können entbinden, und eine nicht entscheidungsfähige Person kann es nicht. -/
theorem keine_entbindung_durch_vertreter (e : Bool) : entbindungWirksam false e = false ∧
    entbindungWirksam true false = false := ⟨rfl, rfl⟩

/-- § 37 Abs 4 Z 1 bis 3: Anlass des begründeten Verdachts. -/
inductive Verdacht where
  /-- Z 1: Tod, schwere Körperverletzung oder Vergewaltigung durch eine gerichtlich strafbare Handlung. -/
  | toetungOderSchwereGewalt
  /-- Z 2: Misshandlung usw. von Kindern oder Jugendlichen. -/
  | kinder
  /-- Z 3: Misshandlung usw. nicht handlungs- oder entscheidungsfähiger oder wehrloser Volljähriger. -/
  | wehrloseErwachsene
  deriving DecidableEq, Repr

/-- Die Umstände der §§ 37 Abs 5 und 6. -/
structure Anzeigelage where
  verdacht : Verdacht
  /-- Die Anzeige widerspricht dem ausdrücklichen Willen der entscheidungsfähigen Patientin. -/
  gegenWillen : Bool
  /-- Unmittelbare Gefahr für die Patientin oder eine andere Person. -/
  unmittelbareGefahr : Bool
  /-- Die Anzeige beeinträchtigt im konkreten Fall die vom Vertrauen abhängige Tätigkeit (Wertung). -/
  beeintraechtigtTaetigkeit : Wertung := .offen
  /-- Im Dienstverhältnis: an den Dienstgeber gemeldet, und dieser hat angezeigt. -/
  dienstgeberHatAngezeigt : Bool
  /-- Abs 6: Verdacht gegen einen Angehörigen (§ 72 StGB), Kindeswohl erfordert das Unterbleiben, Mitteilung an die
  Kinder- und Jugendhilfe (und gegebenenfalls Kinderschutzeinrichtung) erfolgt. -/
  angehoerigenfall : Bool
  angehoerigenfallBedingungen : Wertung := .offen

/-- § 37 Abs 4 bis 6: Es besteht eine Anzeigepflicht (`ja`), sie entfällt oder die Anzeige darf unterbleiben
(`nein`). Abs 5 Z 1 bis 3 sind alternativ; Abs 6 nur bei Kindern (Z 2). Vor dem 1. 1. 2025 `offen`. -/
def anzeigepflicht (stichtag : Datum) (l : Anzeigelage) : Wertung :=
  if Datum.lt stichtag inkraft2025 then .offen
  else if l.gegenWillen && !l.unmittelbareGefahr then .nein
  else if l.dienstgeberHatAngezeigt then .nein
  else
    let entfaellt := Wertung.oder l.beeintraechtigtTaetigkeit
      (if l.verdacht = .kinder && l.angehoerigenfall then l.angehoerigenfallBedingungen else .nein)
    Wertung.nicht entfaellt

/-- Widerspricht die Anzeige dem Willen und droht keine unmittelbare Gefahr, entfällt die Pflicht, bei jedem
Verdacht. -/
theorem anzeige_entfaellt_bei_willen (s : Datum) (hs : Datum.lt s inkraft2025 = false) (l : Anzeigelage)
    (h1 : l.gegenWillen = true) (h2 : l.unmittelbareGefahr = false) : anzeigepflicht s l = .nein := by
  unfold anzeigepflicht; rw [hs, h1, h2]; rfl

/-- Droht unmittelbare Gefahr und greift kein anderer Ausnahmegrund, ist der Wille der Patientin unbeachtlich. -/
theorem gefahr_schlaegt_willen (s : Datum) (l : Anzeigelage) (hg : l.unmittelbareGefahr = true) (w : Bool) :
    anzeigepflicht s { l with gegenWillen := w } = anzeigepflicht s { l with gegenWillen := false } := by
  simp [anzeigepflicht, hg]

/-- Ein Verdacht ohne jeden Ausnahmegrund. -/
def musterAnzeige : Anzeigelage :=
  { verdacht := .toetungOderSchwereGewalt, gegenWillen := false, unmittelbareGefahr := false,
    beeintraechtigtTaetigkeit := .nein, dienstgeberHatAngezeigt := false, angehoerigenfall := false }

/-- Verdacht gegen einen Angehörigen bei Kindern, mit den Bedingungen des Abs 6. -/
def kinderFall (w : Wertung) : Anzeigelage :=
  { musterAnzeige with verdacht := .kinder, angehoerigenfall := true, angehoerigenfallBedingungen := w }

/-- Ohne Ausnahme besteht die Pflicht; der Angehörigenfall hilft nur bei Kindern; offene Beeinträchtigung heißt
`offen`; vor 2025 `offen`. -/
example :
    anzeigepflicht ⟨2026, 1, 1⟩ musterAnzeige = .ja ∧
    anzeigepflicht ⟨2026, 1, 1⟩ { musterAnzeige with angehoerigenfall := true, angehoerigenfallBedingungen := .ja } = .ja ∧
    anzeigepflicht ⟨2026, 1, 1⟩ (kinderFall .ja) = .nein ∧
    anzeigepflicht ⟨2026, 1, 1⟩ { musterAnzeige with beeintraechtigtTaetigkeit := .offen } = .offen ∧
    anzeigepflicht ⟨2026, 1, 1⟩ { musterAnzeige with dienstgeberHatAngezeigt := true } = .nein ∧
    anzeigepflicht ⟨2024, 1, 1⟩ musterAnzeige = .offen := by decide

/-- § 39: Versicherungsvertrag. -/
structure Versicherung where
  /-- Versicherungssumme je Versicherungsfall in Cent. -/
  summeProFallCent : Nat
  /-- Haftungshöchstgrenze je einjähriger Periode in Cent; `none`: unbegrenzt. -/
  jahreshoechstCent : Option Nat
  /-- Die Nachhaftung ist ausgeschlossen oder zeitlich begrenzt. -/
  nachhaftungBeschraenkt : Bool
  /-- Versicherer ist zum Geschäftsbetrieb in Österreich berechtigt. -/
  versichererBerechtigt : Bool

/-- Eine Million Euro in Cent. -/
def mindestsummeCent : Nat := 100000000

/-- § 39 Abs 1 und 2: Der Vertrag genügt. -/
def versicherungGenuegt (v : Versicherung) : Bool :=
  decide (mindestsummeCent ≤ v.summeProFallCent) && v.versichererBerechtigt && !v.nachhaftungBeschraenkt &&
  (match v.jahreshoechstCent with | none => true | some h => decide (3 * mindestsummeCent ≤ h))

/-- Genau eine Million und genau drei Millionen Jahresgrenze genügen, je ein Cent weniger nicht; die Jahresgrenze
misst sich an der Mindestsumme, nicht an einer höheren vereinbarten Summe. -/
example :
    versicherungGenuegt ⟨100000000, some 300000000, false, true⟩ = true ∧
    versicherungGenuegt ⟨99999999, none, false, true⟩ = false ∧
    versicherungGenuegt ⟨100000000, some 299999999, false, true⟩ = false ∧
    versicherungGenuegt ⟨500000000, some 300000000, false, true⟩ = true ∧
    versicherungGenuegt ⟨100000000, none, true, true⟩ = false := by decide

end AustrianLawLean.PsychG.Berufspflichten
