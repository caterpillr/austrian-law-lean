import AustrianLawLean.KHVG.Direktanspruch
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Fristenhemmung

/-!
# Versicherungsbestätigung und Anzeige des Versicherers (§ 61 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 61 (`NOR40180870`).

* **Bestätigung für die Zulassung:** Der Versicherer stellt sie auf Verlangen binnen fünf Tagen kostenlos aus. Sie ist höchstens ein Jahr lang verwendbar.
* **Prämie nicht gezahlt:** Der Versicherer kann das melden. Dann droht die Aufhebung der Zulassung. Für ein Unfallopfer besteht der Schutz trotzdem weiter.
* **Vertrag beendet:** Der Versicherer muss es melden. Erst ab der Meldung laufen die drei Monate, in denen er einem Unfallopfer noch haftet.
* **Danach** können Zulassungsschein und Kennzeichentafeln bei Gefahr im Verzug sofort abgenommen werden.
* **Seit wann:** § 61 gilt in dieser Fassung seit 1. April 2017. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §61 Abs3` und `§61 Abs4` beim VwGH, `§61` beim OGH, nur Rechtssätze): 12, 5 und 13 Treffer.

* **OGH 1 Ob 224/74, bestätigt in 7 Ob 34/04g, 30. 6. 2004** (RIS-Justiz `RS0065883`): Meldet der Versicherer nur, dass die Prämie nicht bezahlt ist, »haftet der Versicherer in Ansehung eines Dritten unbeschränkt weiter«. Die dort genannte Frist von einem Monat stammt aus dem alten Recht, heute sind es drei Monate.
* **OGH 7 Ob 76/77, 26. 1. 1978, bestätigt in 1 Ob 37/79, 28. 11. 1979** (RIS-Justiz `RS0065656`, `ECLI:AT:OGH0002:1978:RS0065656`): Fehlt der Meldung der vorgeschriebene Inhalt, wird der Versicherer gegenüber dem Opfer nicht frei. »Bei Anführung eines falschen Kennzeichens bleibt die Haftung daher bestehen.« Auch hier stammt die Frist von einem Monat aus dem alten Recht.
* **VwGH 2010/11/0232, 26. 9. 2013** (`ECLI:AT:VWGH:2013:2010110232.X01`): Für die Aufhebung der Zulassung zählt die Anzeige der Leistungsfreiheit und dass bis zum Bescheid keine Mitteilung kam, dass die Versicherung wieder leistet. Zur Fassung vor 2016.
* **VwGH 86/11/0002, 12. 5. 1987** (`ECLI:AT:VWGH:1987:1986110002.X02`): Nach einer Anzeige des Vertragsendes prüft die Behörde nicht, ob die Versicherung in Wahrheit noch besteht.

## Zweifel

* **Fünf Tage:** Ob sich die Frist verlängert, wenn der letzte Tag ein Sonntag ist, sagt § 61 nicht. Das Modell rechnet ohne Verlängerung.
* **Frühjahr 2020:** Fristen, die damals liefen, können gehemmt gewesen sein (§ 132a, `KFG.Fristenhemmung`). Das Ergebnis ist dann `offen` statt `nein`.
* **Nur „kann“:** Bei Prämienverzug muss der Versicherer nicht melden. Ob er es tut, ist offen.

## Nicht modelliert

* @nicht-modelliert 10011384/p61/abs1a/satz1: Angaben in der Bestätigung.
* @nicht-modelliert 10011384/p61/abs1a/z1: Name des Versicherers.
* @nicht-modelliert 10011384/p61/abs1a/z2: Nummer.
* @nicht-modelliert 10011384/p61/abs1a/z3: Hinweis auf österreichisches Recht.
* @nicht-modelliert 10011384/p61/abs1a/z4: Gültigkeitsbeginn.
* @nicht-modelliert 10011384/p61/abs1a/z5: Ausstellungsdatum.
* @nicht-modelliert 10011384/p61/abs1a/s1/satz3: Verweis auf den vorläufigen Schutz nach § 20 KHVG.
* @nicht-modelliert 10011384/p61/abs2/litc/satz2: Inhalt der Verständigung.
* @nicht-modelliert 10011384/p61/abs6: Probe- und Überstellungsfahrten, sinngemäß.
* Aufhebung der Zulassung: `KFG.Zulassung`. Anspruch des Unfallopfers: `KHVG.Direktanspruch`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 61 KFG, § 24 Abs 2 KHVG: Versicherungsbestätigung, Meldung bei Prämienverzug und Vertragsende, Schutz des Unfallopfers, Abnahme der Tafeln | `versicherungsbestaetigung_ein_jahr`, `praemienverzug_schadet_opfer_nicht`, `drei_monate_ab_meldung`

namespace AustrianLawLean.KFG.Versicherungsanzeige

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- § 61 Abs 1: Letzter Tag, um die verlangte Versicherungsbestätigung auszustellen. Sie ist kostenlos.
    * @key 10011384/p61/abs1 -/
def bestaetigungBis (uebernahme : Datum) : Datum := uebernahme.plusTage 5

/-- § 61 Abs 1a Satz 2 und 3: Wird die Bestätigung am Tag `heute` noch berücksichtigt? Das Gesetz stellt auf den Tag ab, an dem sie gereiht wird. Das Jahr läuft ab dem Gültigkeitsbeginn, bei einem Beginn vor der Ausstellung ab der Ausstellung.
    * @key 10011384/p61/abs1a/s1/satz1
    * @key 10011384/p61/abs1a/s1/satz2 -/
def bestaetigungVerwendbar (gueltigAb ausgestellt heute : Datum) : Wertung :=
  let beginn := if Datum.lt gueltigAb ausgestellt then ausgestellt else gueltigAb
  if Datum.lt heute beginn then .nein else Fristenhemmung.mitHemmung beginn (beginn.plusJahre 1) heute (Wertung.ofBool (Datum.le heute (beginn.plusJahre 1)))

/-- Vorgänge bei der Zulassung. -/
inductive Vorgang where
  | zulassung
  | anderesKennzeichen
  | abmeldungOderAufhebung
  deriving DecidableEq, Repr

/-- § 61 Abs 2: Ist der Versicherer von dem Vorgang zu verständigen? `versichererHatAngezeigt`: Er hat das Ende schon selbst nach Abs 4 gemeldet. `eigeneZulassungsstelle`: Die Zulassungsstelle gehört zum selben Versicherer.
    * @key 10011384/p61/abs2/satz1
    * @key 10011384/p61/abs2/lita
    * @key 10011384/p61/abs2/litb
    * @key 10011384/p61/abs2/litc/satz1
    * @key 10011384/p61/abs2/s1 -/
def versichererVerstaendigen (v : Vorgang) (versichererHatAngezeigt eigeneZulassungsstelle : Bool) : Bool :=
  !eigeneZulassungsstelle && (v != .abmeldungOderAufhebung || !versichererHatAngezeigt)

/-- Warum der Versicherer meldet. -/
inductive Grund where
  /-- Erste Prämie nicht rechtzeitig gezahlt oder Folgeprämie nach der Nachfrist offen. -/
  | praemienverzug
  /-- Der Vertrag besteht nicht oder ist beendet. -/
  | vertragsende
  /-- Die Versicherungssumme liegt unter dem gesetzlichen Mindestbetrag. -/
  | summeZuNiedrig
  deriving DecidableEq, Repr

/-- § 61 Abs 3 Satz 1, Abs 4 Satz 1, 4 und 5: Muss der Versicherer melden? `behoerdeHatVerstaendigt`: Er weiß schon von der Behörde, dass das Auto abgemeldet oder die Zulassung aufgehoben ist.
    * @key 10011384/p61/abs3/satz1
    * @key 10011384/p61/abs4/satz1
    * @key 10011384/p61/abs4/satz4
    * @key 10011384/p61/abs4/satz5 -/
def mussMelden (g : Grund) (behoerdeHatVerstaendigt : Bool) : Wertung :=
  match g with
  | .praemienverzug => .offen
  | .vertragsende | .summeZuNiedrig => if behoerdeHatVerstaendigt then .nein else .ja

/-- Wen die Gemeinschaftseinrichtung der Versicherer nach einer Meldung informiert. -/
inductive Weiterleitung where
  /-- Den Zulassungsbesitzer: Die Aufhebung der Zulassung droht. -/
  | zulassungsbesitzer
  | behoerde
  /-- Niemanden, weil schon ein anderer Versicherer für das Fahrzeug haftet. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 61 Abs 3 Satz 2, Abs 4 Satz 2: An wen geht die Meldung weiter? `neuerVersicherer`: In der Deckungsevidenz steht ein anderer haftender Versicherer.
    * @key 10011384/p61/abs3/satz2
    * @key 10011384/p61/abs4/satz2 -/
def weiterleitung (g : Grund) (neuerVersicherer : Bool) : Weiterleitung :=
  match g with
  | .praemienverzug => .zulassungsbesitzer
  | _ => if neuerVersicherer then .niemand else .behoerde

/-- § 61 Abs 4 Satz 3 und 6, § 24 Abs 2 KHVG: Ist ein Unfallopfer am Tag `schaden` noch geschützt, wenn der Vertrag am Tag `beendet` geendet hat (`none`: läuft noch, auch bei Prämienverzug)? `gemeldet`: Meldung des Vertragsendes oder Verständigung durch die Behörde, je nachdem, was früher war.
    * @key 10011384/p61/abs4/satz3
    * @key 10011384/p61/abs4/satz6 -/
def opferGeschuetzt (beendet gemeldet : Option Datum) (schaden : Datum) : Bool :=
  KHVG.Direktanspruch.deckungGegenueberDrittem beendet gemeldet schaden.toTag

/-- § 61 Abs 5: Sind Zulassungsschein und Tafeln sofort abzunehmen? `schutzEndetBald`: Es ist zu erwarten, dass auch ein Unfallopfer keinen Schutz mehr hat.
    * @key 10011384/p61/abs5 -/
def sofortAbnehmen (schutzEndetBald gefahrImVerzug : Bool) : Bool := schutzEndetBald && gefahrImVerzug

/-! ### Sätze -/

/-- **Bestätigung:** Bei Übernahme am 1. März 2027 muss sie bis 6. März da sein, wenn Sie sie verlangen. -/
theorem versicherungsbestaetigung_fuenf_tage : bestaetigungBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 6⟩ := by decide +kernel

/-- **Ein Jahr:** Eine ab 1. März 2027 gültige Bestätigung reicht bis 1. März 2028. Gilt sie rückwirkend, zählt das Jahr ab der Ausstellung. -/
theorem versicherungsbestaetigung_ein_jahr :
    bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 2, 20⟩ ⟨2028, 3, 1⟩ = .ja ∧ bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 2, 20⟩ ⟨2028, 3, 2⟩ = .nein ∧ bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 2, 20⟩ ⟨2027, 2, 28⟩ = .nein ∧
    bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ = .ja ∧ bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ = .nein ∧ bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .nein ∧
    bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 2, 20⟩ ⟨2027, 3, 1⟩ = .ja ∧ bestaetigungVerwendbar ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧ bestaetigungVerwendbar ⟨2019, 4, 1⟩ ⟨2019, 4, 1⟩ ⟨2020, 4, 2⟩ = .offen ∧ bestaetigungVerwendbar ⟨2019, 3, 13⟩ ⟨2019, 3, 13⟩ ⟨2020, 3, 14⟩ = .nein := by decide +kernel

/-- **Melden:** Das Vertragsende muss der Versicherer melden, den Prämienverzug kann er melden. -/
theorem versicherer_melden :
    mussMelden .praemienverzug false = .offen ∧ mussMelden .vertragsende false = .ja ∧ mussMelden .summeZuNiedrig false = .ja ∧ mussMelden .vertragsende true = .nein ∧
    weiterleitung .praemienverzug false = .zulassungsbesitzer ∧ weiterleitung .praemienverzug true = .zulassungsbesitzer ∧ weiterleitung .vertragsende false = .behoerde ∧ weiterleitung .vertragsende true = .niemand := by decide

/-- **Prämie nicht gezahlt:** Solange der Vertrag nicht beendet ist, bleibt ein Unfallopfer an jedem Tag geschützt, auch nach einer Meldung. -/
theorem praemienverzug_schadet_opfer_nicht (g : Option Datum) (t : Datum) : opferGeschuetzt none g t = true := rfl

/-- **Drei Monate ab der Meldung:** Vertrag zu Ende am 1. März 2027, gemeldet am 10. März: Das Unfallopfer ist bis 10. Juni geschützt. Ohne Meldung endet der Schutz nicht. -/
theorem drei_monate_ab_meldung :
    opferGeschuetzt (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 6, 10⟩ = true ∧ opferGeschuetzt (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 6, 11⟩ = false ∧
    opferGeschuetzt (some ⟨2027, 3, 1⟩) none ⟨2030, 1, 1⟩ = true ∧ opferGeschuetzt (some ⟨2027, 3, 1⟩) (some ⟨2027, 2, 10⟩) ⟨2027, 6, 1⟩ = true ∧ opferGeschuetzt (some ⟨2027, 3, 1⟩) (some ⟨2027, 2, 10⟩) ⟨2027, 6, 2⟩ = false := by decide +kernel

/-- **Verständigung des Versicherers:** immer außer bei der eigenen Zulassungsstelle und wenn er das Ende schon selbst gemeldet hat. -/
theorem versicherer_verstaendigen :
    versichererVerstaendigen .zulassung false false = true ∧ versichererVerstaendigen .zulassung true false = true ∧ versichererVerstaendigen .anderesKennzeichen true false = true ∧ versichererVerstaendigen .abmeldungOderAufhebung false false = true ∧
    versichererVerstaendigen .abmeldungOderAufhebung true false = false ∧ versichererVerstaendigen .zulassung false true = false := by decide

/-- **Tafeln sofort weg:** nur wenn der Schutz des Unfallopfers auszulaufen droht und Gefahr im Verzug ist. -/
theorem versicherung_tafeln_weg : sofortAbnehmen true true = true ∧ sofortAbnehmen true false = false ∧ sofortAbnehmen false true = false := by decide

end AustrianLawLean.KFG.Versicherungsanzeige
