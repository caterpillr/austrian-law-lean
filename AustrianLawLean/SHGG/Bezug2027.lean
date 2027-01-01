import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.DatumJahre
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sozialhilfe-Grundsatzgesetz ab 30. Dezember 2026: Bezugsberechtigung, Zuständigkeit, Übergang (§§ 1 bis 4, 8, 10 SH-GG)

Das Sozialhilfe-Grundsatzgesetz ist ein Grundsatzgesetz (Art 12 B-VG): Es richtet sich an die Landesgesetzgebung und gibt keinem Menschen
unmittelbar Geld. Die Länder haben zwölf Monate ab dem 30. Dezember 2026 für ihre Ausführungsgesetze (§ 10 Abs 9). Bis dahin gilt für
Menschen das bisherige Landesrecht (Wiener Mindestsicherungsgesetz, NÖ SAG, Oö. SOHAG und so weiter), danach der Übergang nach § 10 Abs 10.
Die Fassung davor rechnen `SHGG.Bezugsberechtigung`, `SHGG.Hoechstsaetze` und `SHGG.Anrechnung`; auf ihr beruht das Landesrecht.

Geändert durch BGBl. I Nr. 148/2026 (Art 1, kundgemacht am 29. Dezember 2026).

Fassung: RIS, Fassung vom 1. Jänner 2027, CC BY 4.0, Sozialhilfe-Grundsatzgesetz (Gesetzesnummer `20010649`): § 1 (`NOR40282940`),
§ 2 (`NOR40282941`), § 3 (`NOR40282942`), § 4 (`NOR40282943`), § 8 (`NOR40282947`), § 10 (`NOR40282949`).

Zitate:
* **§ 3 Abs 4 Satz 1 SH-GG:** „Leistungen der Sozialhilfe sind von der dauerhaften Bereitschaft zum Einsatz der eigenen Arbeitskraft und zur aktiven Teilnahme an Maßnahmen, die der Steigerung der Arbeitsfähigkeit oder der Vermittelbarkeit der Bezugsberechtigten dienen, abhängig zu machen, soweit dieses Bundesgesetz keine Ausnahmen vorsieht.“
* **§ 3 Abs 6 Satz 3 SH-GG:** „Die Landesgesetzgebung hat Leistungen der Sozialhilfe mit längstens zwölf Monaten zu befristen; Ausnahmen können insbesondere für dauerhaft erwerbsunfähige Bezugsberechtigte vorgesehen werden.“
* **§ 3 Abs 7 SH-GG:** „Zuständig für die Gewährung von Sozialhilfe ist jenes Land, in dem die Person, die Leistungen der Sozialhilfe geltend macht, ihren Hauptwohnsitz (Art. 6 Abs. 3 B-VG) und ihren tatsächlichen dauernden Aufenthalt hat.“
* **§ 3 Abs 8 SH-GG:** „Bei österreichischen Staatsbürgern, die aus dem Ausland zurückkehren und noch über keinen Hauptwohnsitz und dauernden Aufenthalt im Inland verfügen, ist jenes Land für die Gewährung von Sozialhilfe einschließlich von Leistungen nach § 2 Abs. 4 erster Satz zuständig, in dem diese Person ihren letzten Hauptwohnsitz im Inland hatte; bei Fehlen eines solchen jenes Land, in dem die Leistungen erstmals geltend gemacht werden.“
* **§ 4 Abs 1 Satz 1 SH-GG:** „Leistungen der Sozialhilfe sind unbeschadet zwingender völkerrechtlicher Verpflichtungen (wie Art. 12 des Übereinkommens des Europarats zur Bekämpfung des Menschenhandels, BGBl. III Nr. 10/2008) oder unionsrechtlicher Verpflichtungen ausschließlich österreichischen Staatsbürgern und Personen mit Flüchtlingseigenschaft sowie deren Angehörigen mit einem Aufenthaltstitel nach § 46a des Niederlassungs- und Aufenthaltsgesetzes (NAG), BGBl. I Nr. 100/2005, im Übrigen nur dauerhaft niedergelassenen Fremden zu gewähren, die sich seit mindestens fünf Jahren dauerhaft tatsächlich und rechtmäßig im Bundesgebiet aufhalten.“
* **§ 4 Abs 2 Satz 1 SH-GG:** „Personen mit Status subsidiären Schutzes sowie deren Angehörigen mit einem Aufenthaltstitel nach § 46a NAG sind ausschließlich Kernleistungen der Sozialhilfe zu gewähren, die das Niveau der Grundversorgung (Grundversorgungsvereinbarung – Art. 15a B-VG), BGBl. I Nr. 80/2004, nicht übersteigen.“
* **§ 10 Abs 9 Satz 2 SH-GG:** „Die Ausführungsgesetze der Länder sind binnen 12 Monaten ab Inkrafttreten dieses Bundesgesetzes zu erlassen.“
* **§ 10 Abs 10 Satz 3 SH-GG:** „Spätestens nach Ablauf von 12 Monaten ab Inkrafttreten des jeweiligen Ausführungsgesetzes ist sicherzustellen, dass bestehende Bescheide oder privatrechtliche Vereinbarungen außer Kraft treten und die Anspruchsvoraussetzungen gegenüber bisherigen Leistungsempfängern nach Maßgabe der neuen Rechtslage geprüft werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zur neuen Fassung (seit 30. Dezember 2026) ist keine Entscheidung zu erwarten und keine abgefragt. Zur Fassung davor: VfGH G 164/2019
(`ECLI:AT:VFGH:2019:G164.2019`, siehe `SHGG.Bezugsberechtigung`) und VfGH G 270/2022 (`ECLI:AT:VFGH:2023:G270.2022`); VwGH und VfGH
zum Übergang nach § 10 Abs 10 sind nicht abgefragt.

Hinweis (gelesen, nicht verwertet): Die Abfrage `ris.py judikatur` am 1. Jänner 2027 (nur Rechtssätze) ergab für ‚Sozialhilfe-GrundsatzG §4‘ beim VfGH 5 und beim VwGH 13 Treffer. Gesichtet sind nur
die Köpfe, die Rechtssätze zur alten Fassung nicht gelesen.

## Spannungen

### Bisheriger Ausschluss ganzer Gruppen durch die Länder (subsidiär Schutzberechtigte)

**Art:** Novelle.
**Wortlaut:** § 4 Abs 2 SH-GG verlangt für subsidiär Schutzberechtigte Kernleistungen bis zum Niveau der Grundversorgung („sind … zu
gewähren“); die frühere Ermächtigung der Länder zu weiteren Ausschlüssen (§ 4 Abs 3 alter Fassung) steht nicht mehr im Text.
**Rechtsprechung:** Keine zur neuen Fassung gefunden (nicht abgefragt).
**Modell:** `personenkreis` gibt nur das Grundsatzgesetz wieder. Ob § 5 Abs 3 Z 2 WMG und § 5 Abs 5 Z 5 Oö. SOHAG damit vereinbar sind
(Grundversorgung außerhalb der Sozialhilfe), entscheidet das Modell nicht.

## Befunde

* **Fünf Jahre bleiben (`shgg_fuenf_jahre_in_monaten`):** Dauerhaft niedergelassene Fremde gehören ohne zwingende Gleichstellung erst mit 60
  Monaten zum Personenkreis, nicht mit 59.
* **Flüchtlinge und ihre Angehörigen mit § 46a (`shgg_fluechtlingsangehoerige_im_kreis`):** Sie gehören zum Personenkreis ohne Wartezeit.
* **Bis zum Ausführungsgesetz gilt das bisherige Landesrecht (`shgg_vor_ausfuehrungsgesetz_altes_landesrecht`):** Wer heute (1. Jänner 2027)
  einen Antrag stellt, wird nach dem Landesrecht beurteilt, das gerade gilt.

## Annahmen und Lesarten

* ‚Fünf Jahre‘ zählt das Modell in vollen Monaten (60). Die Berechnung der Frist auf den Tag ist nicht modelliert.
* Der Fall, dass ein Land die Frist des § 10 Abs 9 versäumt, ist ‚offen‘ (Art 15 Abs 6 B-VG: die Zuständigkeit geht dann auf den Bund
  über, siehe `Grundlagen.Stufenbau`); der Stichtag 30. Dezember 2027 ist die Lesart ‚binnen 12 Monaten ab dem 30. Dezember 2026‘.
* Am Jahrestag des Ausführungsgesetzes (12 Monate) ist offen, ob ein alter Bescheid noch wirkt (‚spätestens nach Ablauf‘).

## Nicht modelliert

* @nicht-modelliert 20010649/p1/t1: Zielbestimmung (‚sollen‘), keine Rechtsfolge für Einzelne.
* @nicht-modelliert 20010649/p1/z1: Zielbestimmung.
* @nicht-modelliert 20010649/p1/z2: Zielbestimmung.
* @nicht-modelliert 20010649/p1/z3: Zielbestimmung.
* @nicht-modelliert 20010649/p1/z4: Zielbestimmung.
* @nicht-modelliert 20010649/p2/abs1: Begriff Sozialhilfe, ohne eigene Rechnung.
* @nicht-modelliert 20010649/p2/abs2: Inhalt des Lebensunterhalts, Begriffsumschreibung.
* @nicht-modelliert 20010649/p2/abs3: Inhalt des Wohnbedarfs, Begriffsumschreibung.
* @nicht-modelliert 20010649/p2/abs4/satz1: sonstige Leistungen bei Alter, Krankheit, Behinderung bleiben unberührt, Abgrenzung ohne Rechnung.
* @nicht-modelliert 20010649/p2/abs4/satz2: besondere Landesvorschriften bei Pflege oder Behinderung bleiben unberührt.
* @nicht-modelliert 20010649/p2/abs5/satz1: Wohnbeihilfegesetze unterliegen dem Gesetz nicht, Abgrenzung.
* @nicht-modelliert 20010649/p2/abs5/satz2: Ermächtigung (‚kann‘) an das Land zum Ausschluss gleichzeitigen Bezugs; Wirkung hängt vom Landesgesetz ab.
* @nicht-modelliert 20010649/p3/abs1: Gesetzesbindung der Landesgesetzgebung, Adressat ist das Land.
* @nicht-modelliert 20010649/p3/abs2: Notlage und Bemühen sind Tatfragen, die das Landesrecht näher fasst.
* @nicht-modelliert 20010649/p3/abs3: Subsidiarität, Anrechnung in `SHGG.Pflichten2027`.
* @nicht-modelliert 20010649/p3/abs4/satz1: Bereitschaft zum Einsatz der Arbeitskraft, Ausnahmen und Rechtsfolgen in `SHGG.Pflichten2027`.
* @nicht-modelliert 20010649/p3/abs4/satz2: Verweis auf die Pflichten nach dem Integrationsgesetz, dort modelliert (`IntG.Zielgruppen`).
* @nicht-modelliert 20010649/p3/abs5/satz1: Vorrang von Sachleistungen ‚soweit effizienter‘, Ermessen des Landes.
* @nicht-modelliert 20010649/p3/abs5/satz2: Sachleistung beim Wohnbedarf ‚sofern nicht unzweckmäßig‘, Ermessen des Landes.
* @nicht-modelliert 20010649/p3/abs5/satz3: Begriff der Sachleistung.
* @nicht-modelliert 20010649/p3/abs6/satz2: Vorabgewährung unaufschiebbarer Leistungen ‚kann‘, kein Anspruch.
* @nicht-modelliert 20010649/p3/abs6/satz4: neuerliche Zuerkennung zulässig, wenn die Voraussetzungen weiter vorliegen; folgt nicht von selbst (Aussage ohne eigene Rechnung).
* @nicht-modelliert 20010649/p4/abs2/satz2: Wohngeldleistung nach Art 31 Abs 2 VO (EU) 2024/1347; Höhe nach Unionsrecht und Landesrecht, nicht gerechnet.
* @nicht-modelliert 20010649/p8/abs1: Ermächtigung zur Datenverarbeitung durch das Land, kein Anspruch und keine Pflicht für Betroffene.
* @nicht-modelliert 20010649/p8/abs2: Datenabgleich zwischen Behörden, Pflicht der Landesgesetzgebung.
* @nicht-modelliert 20010649/p10/abs1: Vollzugszuständigkeit nach Art 15 Abs 8 B-VG.
* @nicht-modelliert 20010649/p10/abs2/satz1: Inkrafttreten der ursprünglichen Fassung (1. Juni 2019), erledigt.
* @nicht-modelliert 20010649/p10/abs2/satz2: Ausführungsfrist der ursprünglichen Fassung, abgelaufen.
* @nicht-modelliert 20010649/p10/abs3/satz1: Übergang 2019 bis 2021, erledigt.
* @nicht-modelliert 20010649/p10/abs3/satz2: Übergang 2019 bis 2021, erledigt.
* @nicht-modelliert 20010649/p10/abs4/satz1: Inkrafttreten BGBl. I Nr. 78/2022, erledigt.
* @nicht-modelliert 20010649/p10/abs4/satz2: Ausführungsfrist BGBl. I Nr. 78/2022, abgelaufen.
* @nicht-modelliert 20010649/p10/abs5/satz1: Inkrafttreten BGBl. I Nr. 20/2024, erledigt.
* @nicht-modelliert 20010649/p10/abs5/satz2: Ausführungsfrist BGBl. I Nr. 20/2024, abgelaufen.
* @nicht-modelliert 20010649/p10/abs6/satz1: Inkrafttreten BGBl. I Nr. 109/2024, erledigt.
* @nicht-modelliert 20010649/p10/abs6/satz2: Ausführungsfrist BGBl. I Nr. 109/2024, abgelaufen.
* @nicht-modelliert 20010649/p10/abs7/satz1: Inkrafttreten BGBl. I Nr. 144/2024, erledigt.
* @nicht-modelliert 20010649/p10/abs7/satz2: Ausführungsfrist BGBl. I Nr. 144/2024, abgelaufen.
* @nicht-modelliert 20010649/p10/abs8/satz1: Außerkrafttreten durch BGBl. I Nr. 25/2025, erledigt.
* @nicht-modelliert 20010649/p10/abs8/satz2: Ausführungsfrist zu BGBl. I Nr. 25/2025, abgelaufen.
* @nicht-modelliert 20010649/p10/abs10/satz1: Pflicht zu angemessenen Übergangsbestimmungen, Adressat Land; die Folge steht in `massgeblich`.
* Ergänzende Regeln der Länder, Kernleistungen auf Niveau der Grundversorgung (Höhe), die unionsrechtliche Gleichstellung selbst.

## Mutation

`tools/mutiere.py`: 70 gültige Mutanten, 68 getötet. Die beiden Überlebenden
in den Armen `.antragstellerSchutz` und `.ausreisepflichtig` von `personenkreis` sind gleichwertig: `ausgeschlossen` greift vorher.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4, 8, 10 SH-GG in der Fassung ab 30. 12. 2026 (Bezugsberechtigung, Zuständigkeit, Übergang) | `shgg_fuenf_jahre_in_monaten`, `shgg_fluechtlingsangehoerige_im_kreis`, `shgg_vor_ausfuehrungsgesetz_altes_landesrecht`

set_option autoImplicit false

namespace AustrianLawLean.SHGG.Bezug2027

open AustrianLawLean.Grundlagen (Bundesland Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Status der Person (§ 4 Abs 1 bis 3). -/
inductive Status where
  /-- Österreichische Staatsbürgerschaft (Abs 1 Satz 1). -/
  | oesterreicher
  /-- Flüchtlingseigenschaft oder Angehörige mit Aufenthaltstitel nach § 46a NAG (Abs 1 Satz 1). -/
  | fluechtlingOderAngehoerige
  /-- Fremde im Übrigen (Abs 1 Satz 1 und 2); `niedergelassen`: dauerhaft niedergelassen, `monate`: volle Monate dauerhaften,
      tatsächlichen und rechtmäßigen Aufenthalts, `gleichstellung`: zwingend geboten und nach Anhörung der Fremdenbehörde im Einzelfall
      festgestellt. -/
  | fremder (niedergelassen : Bool) (monate : Nat) (gleichstellung : Bool)
  /-- Subsidiärer Schutz oder Angehörige mit Aufenthaltstitel nach § 46a NAG (Abs 2). -/
  | subsidiaer
  /-- Antrag auf internationalen Schutz (Abs 3 Z 2). -/
  | antragstellerSchutz
  /-- Ausreisepflichtige Fremde (Abs 3 Z 3). -/
  | ausreisepflichtig
  deriving DecidableEq, Repr

/-- Die Angaben zur Person. -/
structure Person where
  /-- Rechtlicher Status. -/
  status : Status
  /-- Abs 3 Z 1: tatsächlicher Aufenthalt im Bundesgebiet. -/
  aufenthaltImBundesgebiet : Bool
  /-- Abs 3 Z 4: Verurteilung wegen Vorsatztat zu unbedingter Freiheitsstrafe, in vollen Monaten (0: keine). -/
  strafmonate : Nat
  /-- Abs 3 Z 4: derzeit in Strafhaft in einer Anstalt (§ 8 StVG). -/
  inStrafhaft : Bool

/-- Ergebnis nach § 4. -/
inductive Kreis where
  /-- Gehört zum Personenkreis; ob Notlage und übrige Voraussetzungen vorliegen, ist damit nicht gesagt. -/
  | imPersonenkreis
  /-- Nur Kernleistungen auf Niveau der Grundversorgung (Abs 2). -/
  | nurKernleistungen
  /-- Nicht im Personenkreis des Abs 1. -/
  | nichtImKreis
  /-- Zwingend ausgeschlossen (Abs 3). -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- § 4 Abs 3: zwingende Ausschlüsse. Die Strafhaft verlangt mindestens sechs Monate Strafe und die Verbüßung.
    @key 20010649/p4/abs3/satz1
    @key 20010649/p4/abs3/z1
    @key 20010649/p4/abs3/z2
    @key 20010649/p4/abs3/z3
    @key 20010649/p4/abs3/z4 -/
def ausgeschlossen (p : Person) : Bool :=
  !p.aufenthaltImBundesgebiet || (p.inStrafhaft && decide (6 ≤ p.strafmonate)) ||
    p.status == .antragstellerSchutz || p.status == .ausreisepflichtig

/-- § 4 Abs 1 bis 3: Personenkreis ab 30. Dezember 2026 (für das Ausführungsgesetz des Landes).
    @key 20010649/p4/abs1/satz1
    @key 20010649/p4/abs1/satz2
    @key 20010649/p4/abs2/satz1 -/
def personenkreis (p : Person) : Kreis :=
  if ausgeschlossen p then .ausgeschlossen
  else match p.status with
    | .oesterreicher => .imPersonenkreis
    | .fluechtlingOderAngehoerige => .imPersonenkreis
    | .fremder niedergelassen monate gleichstellung =>
        if (niedergelassen && decide (60 ≤ monate)) || gleichstellung then .imPersonenkreis else .nichtImKreis
    | .subsidiaer => .nurKernleistungen
    | .antragstellerSchutz => .ausgeschlossen
    | .ausreisepflichtig => .ausgeschlossen

/-- Muster: eine Person mit österreichischer Staatsbürgerschaft im Bundesgebiet, ohne Strafe. -/
def muster : Person :=
  { status := .oesterreicher, aufenthaltImBundesgebiet := true, strafmonate := 0, inStrafhaft := false }

/-- Jeder Ausgang kommt vor; die Strafhaft zählt erst ab sechs Monaten. -/
example :
    personenkreis muster = .imPersonenkreis ∧
    personenkreis { muster with status := .subsidiaer } = .nurKernleistungen ∧
    personenkreis { muster with status := .antragstellerSchutz } = .ausgeschlossen ∧
    personenkreis { muster with status := .ausreisepflichtig } = .ausgeschlossen ∧
    personenkreis { muster with aufenthaltImBundesgebiet := false } = .ausgeschlossen ∧
    personenkreis { muster with inStrafhaft := true, strafmonate := 6 } = .ausgeschlossen ∧
    personenkreis { muster with inStrafhaft := true, strafmonate := 5 } = .imPersonenkreis ∧
    personenkreis { muster with inStrafhaft := false, strafmonate := 6 } = .imPersonenkreis ∧
    personenkreis { muster with status := .fremder true 60 false } = .imPersonenkreis ∧
    personenkreis { muster with status := .fremder false 240 false } = .nichtImKreis ∧
    personenkreis { muster with status := .fremder false 1 true } = .imPersonenkreis := by
  decide

/-- Dauerhaft niedergelassene Fremde ohne zwingende Gleichstellung: mit 59 Monaten nicht, mit 60 Monaten im Personenkreis. -/
theorem shgg_fuenf_jahre_in_monaten :
    personenkreis { muster with status := .fremder true 59 false } = .nichtImKreis ∧
    personenkreis { muster with status := .fremder true 60 false } = .imPersonenkreis := by
  decide

/-- Flüchtlinge und ihre Angehörigen mit § 46a NAG gehören ohne Wartezeit zum Kreis, gleich wie lange sie da sind. -/
theorem shgg_fluechtlingsangehoerige_im_kreis (m : Nat) :
    personenkreis { muster with status := .fluechtlingOderAngehoerige, strafmonate := m } = .imPersonenkreis := by
  simp [muster, personenkreis, ausgeschlossen]

/-- § 3 Abs 6 Satz 3: Befristung mit längstens zwölf Monaten; Ausnahmen für dauerhaft Erwerbsunfähige ‚können‘ vorgesehen werden.
    `ja`: zulässig nach dem Grundsatz, `offen`: nur, wenn das Land die Ausnahme vorsieht.
    @key 20010649/p3/abs6/satz3 -/
def befristungZulaessig (monate : Nat) (dauerhaftErwerbsunfaehig : Bool) : Wertung :=
  if monate ≤ 12 then .ja else if dauerhaftErwerbsunfaehig then .offen else .nein

example : befristungZulaessig 12 false = .ja ∧ befristungZulaessig 13 false = .nein ∧ befristungZulaessig 13 true = .offen := by
  decide

/-- § 3 Abs 6 Satz 1: Bedarfszeitraum beginnt frühestens mit dem erstmaligen Antrag, außer die Behörde wird amtswegig tätig.
    @key 20010649/p3/abs6/satz1 -/
def zeitraumBeginnt (tag antrag : Datum) (amtswegig tatsaechlichUndRechtmaessigImInland : Bool) : Bool :=
  tatsaechlichUndRechtmaessigImInland && (amtswegig || !Datum.lt tag antrag)

example :
    zeitraumBeginnt ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ false true = true ∧
    zeitraumBeginnt ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ false true = false ∧
    zeitraumBeginnt ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ true true = true ∧
    zeitraumBeginnt ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ false false = false := by
  decide

/-- § 3 Abs 7 und 8: das zuständige Land. `wohnsitz`: Land, in dem Hauptwohnsitz und tatsächlicher dauernder Aufenthalt liegen
    (Abwesenheiten aus wichtigen Gründen unterbrechen nicht); sonst nur für zurückkehrende Österreicherinnen und Österreicher der
    letzte Hauptwohnsitz, fehlt er, das Land der ersten Geltendmachung; sonst `none` (nicht geregelt).
    @key 20010649/p3/abs7/satz1
    @key 20010649/p3/abs8
    @key 20010649/p3/abs7/satz2 -/
def zustaendigesLand (wohnsitz : Option Bundesland) (rueckkehrerOesterreicher : Bool) (letzterHauptwohnsitz : Option Bundesland)
    (ersteGeltendmachung : Bundesland) : Option Bundesland :=
  match wohnsitz with
  | some l => some l
  | none => if rueckkehrerOesterreicher then some (letzterHauptwohnsitz.getD ersteGeltendmachung) else none

example :
    zustaendigesLand (some .wien) true (some .tirol) .salzburg = some .wien ∧
    zustaendigesLand none true (some .tirol) .salzburg = some .tirol ∧
    zustaendigesLand none true none .salzburg = some .salzburg ∧
    zustaendigesLand none false (some .tirol) .salzburg = none := by
  decide

/-- Welches Recht für die Person gilt. -/
inductive Rechtslage where
  /-- Das bisherige Landesrecht. -/
  | bisherigesLandesrecht
  /-- Das neue Ausführungsgesetz des Landes. -/
  | neuesAusfuehrungsgesetz
  /-- Nicht aus dem Grundsatzgesetz zu entnehmen. -/
  | offen
  deriving DecidableEq, Repr

/-- Letzter Tag, bis zu dem die Länder ihr Ausführungsgesetz erlassen müssen (Lesart: 12 Monate ab dem 30. Dezember 2026).
    @key 20010649/p10/abs9/satz1
    @key 20010649/p10/abs9/satz2 -/
def ausfuehrungsfristEnde : Datum := ⟨2027, 12, 30⟩

/-- Die Lage der Person beim Übergang (§ 10 Abs 10). -/
structure Lage where
  /-- Tag des Inkrafttretens des Ausführungsgesetzes des Landes; `none`: noch keines. -/
  ausfuehrungsgesetz : Option Datum
  /-- Tag des Antrags. -/
  antrag : Datum
  /-- Beruht der Bezug auf einem Bescheid oder einer Vereinbarung nach der bisherigen Rechtslage? -/
  zuerkannt : Bool

/-- § 10 Abs 9 und 10: welches Recht am Tag `t` gilt. Ab Inkrafttreten gestellte Anträge: sofort neu. Früher Zuerkanntes bleibt bei
    Vorliegen der bisherigen Voraussetzungen bestehen und endet spätestens nach Ablauf von 12 Monaten; am Jahrestag ist es offen. Ein
    früherer, noch nicht entschiedener Antrag ist nicht geregelt.
    @key 20010649/p10/abs10/satz2
    @key 20010649/p10/abs10/satz3
    @key 20010649/p10/abs10/satz4 -/
def massgeblich (l : Lage) (t : Datum) : Rechtslage :=
  match l.ausfuehrungsgesetz with
  | none => if Datum.le t ausfuehrungsfristEnde then .bisherigesLandesrecht else .offen
  | some a =>
      if Datum.lt t a then .bisherigesLandesrecht
      else if !Datum.lt l.antrag a then .neuesAusfuehrungsgesetz
      else if !l.zuerkannt then .offen
      else if Datum.lt t (Datum.plusJahre a 1) then .bisherigesLandesrecht
      else if Datum.lt (Datum.plusJahre a 1) t then .neuesAusfuehrungsgesetz
      else .offen

/-- Beispiele (Ausführungsgesetz ab 1. Juli 2027): jeder Ausgang, jede Grenze. -/
example :
    let l : Lage := { ausfuehrungsgesetz := some ⟨2027, 7, 1⟩, antrag := ⟨2027, 1, 1⟩, zuerkannt := true }
    massgeblich l ⟨2027, 6, 30⟩ = .bisherigesLandesrecht ∧
    massgeblich l ⟨2028, 6, 30⟩ = .bisherigesLandesrecht ∧
    massgeblich l ⟨2028, 7, 1⟩ = .offen ∧
    massgeblich l ⟨2028, 7, 2⟩ = .neuesAusfuehrungsgesetz ∧
    massgeblich { l with antrag := ⟨2027, 7, 1⟩ } ⟨2027, 7, 1⟩ = .neuesAusfuehrungsgesetz ∧
    massgeblich { l with zuerkannt := false } ⟨2027, 8, 1⟩ = .offen ∧
    massgeblich { l with ausfuehrungsgesetz := none } ⟨2027, 12, 30⟩ = .bisherigesLandesrecht ∧
    massgeblich { l with ausfuehrungsgesetz := none } ⟨2027, 12, 31⟩ = .offen := by
  decide +kernel

/-- Solange das Land noch kein Ausführungsgesetz erlassen hat, gilt am 1. Jänner 2027 das bisherige Landesrecht, gleich wann und wie
    der Antrag gestellt wurde. -/
theorem shgg_vor_ausfuehrungsgesetz_altes_landesrecht (antrag : Datum) (zuerkannt : Bool) :
    massgeblich { ausfuehrungsgesetz := none, antrag := antrag, zuerkannt := zuerkannt } ⟨2027, 1, 1⟩
      = .bisherigesLandesrecht := by
  simp only [massgeblich]
  decide


/-- Die Ausschlüsse selbst, auch vor der Fallunterscheidung nach dem Status. -/
example :
    ausgeschlossen { muster with status := .antragstellerSchutz } = true ∧
    ausgeschlossen { muster with status := .ausreisepflichtig } = true := by
  decide

end AustrianLawLean.SHGG.Bezug2027
