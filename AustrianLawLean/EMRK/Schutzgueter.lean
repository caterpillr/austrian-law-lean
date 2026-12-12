import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.StGG.Hausrecht

/-!
# Art 8 Abs 1 EMRK: Die vier Schutzgüter (Privatleben, Familienleben, Wohnung, Briefverkehr)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Europäische Menschenrechtskonvention (Gesetzesnummer 10000308), Art 8 `NOR12016939`.
Rechtsprechung am 11. Dezember 2026 im RIS gelesen: `ris.py judikatur "EMRK Art12" --gericht Vfgh --text` (9 Treffer, alle gelesen) und
`ris.py judikatur "EMRK Art8" --gericht Vfgh --suchworte "Lebensgemeinschaft Familienleben Schutzbereich" --text` (4 Treffer, alle gelesen). Nur Normtext und
Rechtssätze des RIS; der EGMR wird nur genannt, soweit ein Rechtssatz des VfGH ihn nennt.

Zitat: **Art 8 Abs 1 EMRK:** „Jedermann hat Anspruch auf Achtung seines Privat- und Familienlebens, seiner Wohnung und seines Briefverkehrs.“
(Art 8 Abs 2, die Eingriffsschranke, steht mit dem Wortlaut in `EMRK.Eingriff`.)

## Was dieses Modul zeigt

`EMRK.Eingriff` prüft einen Eingriff in Stufen und nimmt als erste Stufe den **Schutzbereich** als fertige Wertung hin. Dieses Modul liefert diese Stufe nach dem Wortlaut des
Abs 1: Der Katalog nennt vier Schutzgüter, und ein Lebensbereich ist geschützt, wenn er unter **eines** davon fällt. Welche Lebensbereiche das sind, ist eine Auslegung; das
Modell trägt sie als `Wertung` mit der Voreinstellung `offen` ein (AGENTS.md 3.2). `offen` heißt „nicht entschieden“, nie „nicht geschützt“: Aus „nicht geprüft“ wird nie
„nicht betroffen“. Die Eingriffsprüfung selbst (gesetzliche Grundlage, Ziel, Verhältnismäßigkeit) bleibt in `EMRK.Eingriff.pruefe`, nichts davon wird hier verdoppelt.

## Rechtsprechung (Rechtssätze des VfGH, im Wortlaut)

* **VfGH G16/2013 ua** (10. 12. 2013, ECLI:AT:VFGH:2013:G16.2013, Rechtssatz JFR_20131210_13G00016_01): „Gleichgeschlechtliche Beziehungen fallen nicht nur unter den Begriff des „Privatlebens“,
  sondern, wenn die Personen in einer gleichgeschlechtlichen de facto-Partnerschaft in einem gemeinsamen Haushalt leben, auch unter den Schutz des „Familienlebens“ nach Art8 Abs1 EMRK“.
  Und: „Der Wunsch, ein Kind zu haben und sich zu diesem Zweck natürlicher oder medizinisch unterstützter Methoden der Fortpflanzung zu bedienen, unterliegt nach herrschender Lehre und
  Rechtsprechung als Teil des Privatlebens ebenso dem Schutzbereich des Art8 EMRK.“
* **VfGH G230/2021** (30. 6. 2022, ECLI:AT:VFGH:2022:G230.2021, Rechtssatz JFR_20220630_21G00230_01): „Nach der Rsp des EGMR, der der VfGH gefolgt ist, fallen gleichgeschlechtliche Beziehungen,
  wenn die Personen in einer de facto-Partnerschaft in einem gemeinsamen Haushalt leben, unter den Schutz des „Familienlebens“ nach Art8 Abs1 EMRK. Kinder aus Beziehungen, die als „Familienleben“
  unter dem Schutz von Art8 Abs1 EMRK stehen, sind auf Grund der Geburt und ab dieser Teil dieses Familienlebens.“
* **VfGH B1405/10** (22. 9. 2011, ECLI:AT:VFGH:2011:B1405.2010, Rechtssatz JFR_09889078_10B01405_01, zwei verschiedengeschlechtliche Personen): „Lebensgemeinschaft der Beschwerdeführer im Schutzbereich des
  Familienlebens gemäß Art8 EMRK“. Der Rechtssatz nennt den gemeinsamen Haushalt hier nicht ausdrücklich.
* **VfGH G91/98; G116/98** (14. 10. 1999, ECLI:AT:VFGH:1999:G91.1998, Rechtssatz JFR_10008986_98G00091_01): „Es besteht kein Zweifel, daß der von Ehegatten oder Lebensgefährten gefaßte Entschluß, ein Kind
  haben zu wollen und sich hiezu erforderlicher medizinischer Unterstützung zu bedienen, dem Schutzbereich des Art8 Abs1 EMRK unterliegt.“ Und: „Für die Qualifikation eines Lebensbereiches als zum
  Schutzbereich gehörend kommt es grundsätzlich nicht darauf an, ob und inwieweit aus dem rein privaten Rahmen herausgetreten werden muß, bzw. ob und in welchem Umfang gegebenenfalls dritte Personen und
  Institutionen mitwirken müssen.“ Der Grad der „Öffentlichkeit“ einer solchen Beteiligung Dritter sei „im Rahmen der Prüfung der Rechtfertigung eines Eingriffes nach Art8 Abs2 EMRK zu berücksichtigen“.

## Modell

* **`Lebensbereich`:** Für jedes der vier Schutzgüter eine Wertung, ob der Lebensbereich darunter fällt (Voreinstellung `offen`). **`Lebensbereich.schutzbereich`** ist das Kleene-„oder“ der vier:
  `ja`, wenn eines `ja` ist (`schutzbereich_ja_iff`); `nein` nur, wenn **alle** vier `nein` sind (`schutzbereich_nein_iff`); sonst `offen`. Ein leerer Lebensbereich ist `offen`, nicht „nicht betroffen“
  (`leer_ist_offen`).
* **`Lebensform` und `Lebensform.bereich`:** Die Zuordnungen, die die gelesenen Rechtssätze **ausdrücklich** treffen (de facto-Partnerschaft im gemeinsamen Haushalt: Familienleben; gleichgeschlechtliche Beziehung
  und Kinderwunsch: Privatleben; Kind aus einem Familienleben: Teil davon). Jede andere Lebensform ist `sonstige` und bleibt in allen vier Gütern `offen`. **Ehe und eingetragene Partnerschaft** sind bewusst nicht
  eigens aufgenommen: Keiner der gelesenen Rechtssätze sagt es ausdrücklich, und das Modell setzt kein `ja` ohne Beleg.
* **`Lebensbereich.ofRaum`:** Der Anschluss an `StGG.Hausrecht` (AP 195, Lauf A): Die „Wohnung“ nennt der Wortlaut des Abs 1 selbst (`ja`); alle anderen Raumarten (zum Hauswesen gehörige Räume, Geschäftsräume,
  sonstige Orte) bleiben `offen`, denn der Wortlaut und die gelesenen Rechtssätze sagen dazu nichts. Das Hausrecht des Art 9 StGG und Art 8 EMRK werden so nebeneinander, nicht ineinander geprüft.
* **`Lebensbereich.sachverhalt`:** Setzt den Schutzbereich in `EMRK.Eingriff.Sachverhalt` ein, damit `EMRK.Eingriff.pruefe` `art8` ihn weiterführt. Der Katalog nennt kein Gut „Korrespondenz“: Der **Briefverkehr**
  ist ein eigenes Schutzgut, was darunter fällt (Briefe, Nachrichten auf dem Handy), ordnet der Aufrufer ein; `StGG.Geheimnis` (Art 10, 10a StGG) hat dazu seine eigene, engere Prüfung.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Alle vier Güter sind `Wertung` mit der Voreinstellung `offen`. Ein feststehendes `nein` bei allen vieren ist die einzige Quelle für „nicht betroffen“; ein feststehendes `ja` bei einem Gut genügt für
„geschützt“, gleich wie die anderen ausfallen (Kleene). Ein `offen` im Schutzbereich ergibt in `EMRK.Eingriff.pruefe` das Ergebnis `offen` an der Stufe `schutzbereich`, nie „gerechtfertigt“
(`unentschieden_gibt_offen`).

## Befunde

* **Ein Schutzgut genügt (`schutzbereich_ja_iff`):** Dass ein Lebensbereich auch unter ein anderes Gut fällt, nimmt ihm den Schutz nicht; nur wenn alle vier `nein` sind, ist Art 8 nicht betroffen.
* **Nicht geprüft ist nicht „nicht betroffen“ (`leer_ist_offen`, `unentschieden_gibt_offen`, `nichtBetroffen_nur_wenn_alle_nein`):** Das Ergebnis `nichtBetroffen` der Eingriffsprüfung entsteht über diese
  Stufe nur aus vier feststehenden `nein`.
* **Das Zusammenleben ohne Ehe ist geschützt, wenn die Rechtssätze es sagen (`lebensgemeinschaft_familienleben`):** Für de facto-Partnerschaften im gemeinsamen Haushalt liegt Familienleben vor
  (G16/2013, G230/2021, B1405/10); die Ehe ist dafür nicht Voraussetzung.
* **Wohnung im Wortlaut, Geschäftsraum offen (`wohnung_und_hausrecht`):** Die Wohnung ist nach dem Wortlaut beider Normen geschützt; bei Geschäftsräumen sagen weder Art 8 Abs 1 noch § 1 HausrechtsG etwas
  und das Modell lässt beides offen.

## Nicht modelliert

* Was im Einzelnen zum Privatleben zählt (der Katalog der Lebensbereiche in der Rechtsprechung des EGMR), die positiven Schutzpflichten, die Drittwirkung, die Frage, wann ein Eingriff vorliegt
  (das ist eine Einordnung des Aufrufers und seit AP 204 eine `Wertung`, siehe `EMRK.Eingriff.Sachverhalt.eingriff`; diese Brücke nimmt `ja` oder `nein` und reicht es als `Wertung.ofBool` weiter).
* Die Rechtsprechung des EGMR selbst; sie wurde nicht gelesen und wird nur genannt, wo ein Rechtssatz des VfGH sie nennt.
* Ehe und eingetragene Partnerschaft als Familienleben, Eltern-Kind-Beziehungen ohne gemeinsamen Haushalt und Beziehungen volljähriger Verwandter (kein gelesener Rechtssatz dazu).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Schutzgueter

open Grundlagen.Wertung
open AustrianLawLean.EMRK.Eingriff (Sachverhalt Ziel Ergebnis Stufe art8 pruefe)

/-- Die vier Schutzgüter des Art 8 Abs 1 EMRK: „Privat- und Familienlebens, seiner Wohnung und seines Briefverkehrs“. -/
inductive Gut where
  | privatleben
  | familienleben
  | wohnung
  | briefverkehr
  deriving DecidableEq, Repr

/-- Ein Lebensbereich: Für jedes Schutzgut des Art 8 Abs 1 die Wertung, ob er darunter fällt. Voreinstellung `offen` (nicht entschieden, nie „nicht geschützt“). -/
structure Lebensbereich where
  /-- Fällt er unter das „Privatleben“? -/
  privatleben : Wertung := .offen
  /-- Fällt er unter das „Familienleben“? -/
  familienleben : Wertung := .offen
  /-- Fällt er unter die „Wohnung“? -/
  wohnung : Wertung := .offen
  /-- Fällt er unter den „Briefverkehr“? -/
  briefverkehr : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Wertung für ein bestimmtes Schutzgut. -/
def Lebensbereich.faelltUnter (l : Lebensbereich) : Gut → Wertung
  | .privatleben => l.privatleben
  | .familienleben => l.familienleben
  | .wohnung => l.wohnung
  | .briefverkehr => l.briefverkehr

/-- **Art 8 Abs 1 EMRK:** Der Schutzbereich ist eröffnet, wenn der Lebensbereich unter eines der vier Schutzgüter fällt (Kleene-„oder“ der vier Wertungen). `ja`, wenn eines `ja` ist;
    `nein`, wenn alle `nein` sind; sonst `offen`. -/
def Lebensbereich.schutzbereich (l : Lebensbereich) : Wertung :=
  Wertung.oder (Wertung.oder (Wertung.oder l.privatleben l.familienleben) l.wohnung) l.briefverkehr

/-- Setzt den Schutzbereich in die Eingriffsprüfung ein (`EMRK.Eingriff.Sachverhalt`): `eingriff` ist hier ein `Bool` (die Behörde hat gehandelt, wird als `Wertung.ofBool` an die Schablone gegeben; ein offener Eingriff ist über diese Brücke nicht zu sagen, sondern über `EMRK.Eingriff.Sachverhalt` unmittelbar), alle übrigen Wertungen haben die Voreinstellung `offen`. -/
def Lebensbereich.sachverhalt (l : Lebensbereich) (eingriff : Bool) (ziel : Option Ziel := none)
    (gesetzlicheGrundlage : Wertung := .offen) (zielVerfolgt : Wertung := .offen) (verhaeltnismaessig : Wertung := .offen) :
    Sachverhalt Ziel :=
  { schutzbereich := l.schutzbereich, eingriff := Wertung.ofBool eingriff, gesetzlicheGrundlage := gesetzlicheGrundlage, ziel := ziel,
    zielVerfolgt := zielVerfolgt, verhaeltnismaessig := verhaeltnismaessig }

/-! ## Sätze zur Verknüpfung -/

/-- **Ein Schutzgut genügt:** Der Schutzbereich ist `ja` genau dann, wenn mindestens ein Schutzgut `ja` ist (Wortlaut „seines Privat- und Familienlebens, seiner Wohnung und seines Briefverkehrs“ als
    Katalog). -/
theorem schutzbereich_ja_iff (l : Lebensbereich) :
    l.schutzbereich = .ja ↔ (l.privatleben = .ja ∨ l.familienleben = .ja ∨ l.wohnung = .ja ∨ l.briefverkehr = .ja) := by
  obtain ⟨a, b, c, d⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Lebensbereich.schutzbereich, Wertung.oder]

/-- **Nur aus vier `nein` wird „nicht betroffen“:** Der Schutzbereich ist `nein` genau dann, wenn alle vier Schutzgüter `nein` sind. -/
theorem schutzbereich_nein_iff (l : Lebensbereich) :
    l.schutzbereich = .nein ↔ (l.privatleben = .nein ∧ l.familienleben = .nein ∧ l.wohnung = .nein ∧ l.briefverkehr = .nein) := by
  obtain ⟨a, b, c, d⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> simp [Lebensbereich.schutzbereich, Wertung.oder]

/-- Ein Lebensbereich ohne jede Angabe ist `offen`, nicht „nicht geschützt“ (Voreinstellung `offen`). -/
theorem leer_ist_offen : ({} : Lebensbereich).schutzbereich = .offen := by decide

/-- **Offen ist nicht „nicht betroffen“:** Ist der Schutzbereich `offen`, ist das Ergebnis der Eingriffsprüfung `offen` an der Stufe des Schutzbereichs, gleich wie die anderen Stufen ausfallen. -/
theorem unentschieden_gibt_offen (l : Lebensbereich) (h : l.schutzbereich = .offen) (e : Bool) (z : Option Ziel)
    (g zv v : Wertung) :
    pruefe art8 (l.sachverhalt e z g zv v) = .offen .schutzbereich := by
  simp [Lebensbereich.sachverhalt, pruefe, h]

/-- **„Nicht betroffen“ nur aus vier `nein`:** Liefert die Eingriffsprüfung über diesen Schutzbereich `nichtBetroffen`, waren alle vier Schutzgüter feststehend `nein`. -/
theorem nichtBetroffen_nur_wenn_alle_nein (l : Lebensbereich) (e : Bool) (z : Option Ziel) (g zv v : Wertung)
    (h : pruefe art8 (l.sachverhalt e z g zv v) = .nichtBetroffen) :
    l.privatleben = .nein ∧ l.familienleben = .nein ∧ l.wohnung = .nein ∧ l.briefverkehr = .nein := by
  rw [← schutzbereich_nein_iff]
  cases hs : l.schutzbereich with
  | nein => rfl
  | offen => simp [Lebensbereich.sachverhalt, pruefe, hs] at h
  | ja =>
    simp only [Lebensbereich.sachverhalt, pruefe, hs] at h
    split at h <;> (try split at h) <;> (try split at h) <;> simp_all

/-! ## Zuordnungen der gelesenen Rechtssätze -/

/-- Lebensformen, die ein gelesener Rechtssatz des VfGH ausdrücklich einem Schutzgut zuordnet. Jede andere Lebensform ist `sonstige` (alle vier Güter `offen`). -/
inductive Lebensform where
  /-- De facto-Partnerschaft im gemeinsamen Haushalt (G16/2013 und G230/2021 für gleichgeschlechtliche Paare, B1405/10 für zwei verschiedengeschlechtliche Personen in Lebensgemeinschaft). -/
  | deFactoPartnerschaftImHaushalt
  /-- Gleichgeschlechtliche Beziehung, gleich ob mit oder ohne gemeinsamen Haushalt (G16/2013: „fallen nicht nur unter den Begriff des Privatlebens“). -/
  | gleichgeschlechtlicheBeziehung
  /-- Der Wunsch, ein Kind zu haben, auch mit medizinisch unterstützter Fortpflanzung (G16/2013, G91/98, G230/2021). -/
  | kinderwunsch
  /-- Ein Kind aus einer Beziehung, die als Familienleben unter Art 8 Abs 1 steht (G230/2021: „auf Grund der Geburt und ab dieser Teil dieses Familienlebens“). -/
  | kindAusFamilienleben
  /-- Jede andere Lebensform: nicht entschieden. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Lebensbereich, den die gelesenen Rechtssätze der Lebensform zuordnen. **Auslegung des VfGH, nicht Wortlaut:** der Katalog des Abs 1 selbst nennt keine Lebensformen. -/
def Lebensform.bereich : Lebensform → Lebensbereich
  | .deFactoPartnerschaftImHaushalt => { familienleben := .ja }
  | .gleichgeschlechtlicheBeziehung => { privatleben := .ja }
  | .kinderwunsch => { privatleben := .ja }
  | .kindAusFamilienleben => { familienleben := .ja }
  | .sonstige => {}

/-- Das Zusammenleben ohne Ehe in einer de facto-Partnerschaft im gemeinsamen Haushalt ist geschützt (Familienleben; G16/2013, G230/2021, B1405/10): Der Schutzbereich ist `ja`, die Ehe ist
    dafür nicht Voraussetzung. -/
theorem lebensgemeinschaft_familienleben :
    Lebensform.deFactoPartnerschaftImHaushalt.bereich.schutzbereich = .ja ∧
    Lebensform.deFactoPartnerschaftImHaushalt.bereich.faelltUnter .familienleben = .ja := by
  decide

/-- Nicht-Leerheit der Zuordnungen: jede Lebensform mit Rechtssatz ergibt `ja`; `sonstige` bleibt `offen` (kein „nicht geschützt“ aus fehlender Zuordnung). -/
theorem lebensformen_ergebnisse :
    Lebensform.gleichgeschlechtlicheBeziehung.bereich.schutzbereich = .ja ∧
    Lebensform.kinderwunsch.bereich.schutzbereich = .ja ∧
    Lebensform.kindAusFamilienleben.bereich.schutzbereich = .ja ∧
    Lebensform.sonstige.bereich.schutzbereich = .offen := by
  decide

/-- Der Raum nach Art 8 Abs 1: Die **Wohnung** nennt der Wortlaut („seiner Wohnung“): `ja`; alle anderen Raumarten (`StGG.Hausrecht.Raumart`) bleiben `offen`, weil weder der Wortlaut noch ein gelesener
    Rechtssatz sie zuordnet. -/
def Lebensbereich.ofRaum : StGG.Hausrecht.Raumart → Lebensbereich
  | .wohnung => { wohnung := .ja }
  | _ => {}

/-- **Wohnung im Wortlaut, Geschäftsraum offen:** Für die Wohnung ist der Schutzbereich nach Art 8 Abs 1 und nach dem Hausrecht `ja`; für Geschäftsräume sind beide `offen` (Anschluss an
    `StGG.Hausrecht.Raumart.geschuetzt`). -/
theorem wohnung_und_hausrecht :
    (Lebensbereich.ofRaum .wohnung).schutzbereich = .ja ∧ StGG.Hausrecht.Raumart.geschuetzt .wohnung = .ja ∧
    (Lebensbereich.ofRaum .geschaeftsraum).schutzbereich = .offen ∧ StGG.Hausrecht.Raumart.geschuetzt .geschaeftsraum = .offen := by
  decide

/-! ## Beispiele (alle Ausgänge der Eingriffsprüfung über diesen Schutzbereich) -/

/-- Eine de facto-Partnerschaft im gemeinsamen Haushalt, Eingriff mit Gesetz, Ziel (Rechte anderer), Zielverfolgung und Verhältnismäßigkeit `ja`: gerechtfertigt (Annahmen des Beispiels). -/
example : pruefe art8 (Lebensform.deFactoPartnerschaftImHaushalt.bereich.sachverhalt true (some .rechteAnderer) .ja .ja .ja) = .gerechtfertigt := by decide

/-- Dieselbe Lage, aber die gesetzliche Grundlage fehlt (`nein`): verletzt, auch wenn Zielverfolgung und Verhältnismäßigkeit offen sind. -/
example : pruefe art8 (Lebensform.deFactoPartnerschaftImHaushalt.bereich.sachverhalt true (some .rechteAnderer) .nein .offen .offen) =
    .verletzt .keineGesetzlicheGrundlage := by decide

/-- Lebensform `sonstige`: Der Schutzbereich ist `offen`, das Ergebnis `offen`, auch bei sonst vollständig bejahten Stufen. -/
example : pruefe art8 (Lebensform.sonstige.bereich.sachverhalt true (some .rechteAnderer) .ja .ja .ja) = .offen .schutzbereich := by decide

/-- Vier feststehende `nein`: nicht betroffen (aber nie „erlaubt“, siehe `EMRK.Eingriff.Ergebnis`). -/
example : pruefe art8 (({ privatleben := .nein, familienleben := .nein, wohnung := .nein, briefverkehr := .nein } : Lebensbereich).sachverhalt true) =
    .nichtBetroffen := by decide

/-- Geschützt, aber kein Eingriff: `keinEingriff`. -/
example : pruefe art8 (Lebensform.kinderwunsch.bereich.sachverhalt false) = .keinEingriff := by decide

end AustrianLawLean.EMRK.Schutzgueter
