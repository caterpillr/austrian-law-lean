import AustrianLawLean.GlBG.Fristen
import AustrianLawLean.LAG.Gleichbehandlung

/-!
# Landarbeitsgesetz 2021: Rechtsfolgen, Fristen und Gleichbehandlungsstellen (§§ 142 bis 150 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 142 (`NOR40232761`), § 143 (`NOR40232762`), § 144 (`NOR40232763`), § 145 (`NOR40232764`), § 146 (`NOR40232765`), § 147 (`NOR40232766`), § 148 (`NOR40232767`), § 149 (`NOR40232768`), § 150 (`NOR40232769`).

Zitate:
* **§ 143 Abs 1 Satz 3 LAG:** „Ansprüche nach § 142 Abs. 8 wegen geschlechtsbezogener Belästigung sind binnen eines Jahres, Ansprüche nach § 142 Abs. 8 wegen sexueller Belästigung sind binnen drei Jahren gerichtlich geltend zu machen.“
* **§ 143 Abs 4 LAG** (gekürzt): nach der Zustellung steht „zumindest noch eine Frist von drei Monaten offen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt. Entscheidungen zum GlBG sind Entscheidungen zu einem anderen Gesetz.

## Vergleich mit dem GlBG

| LAG | GlBG | Ergebnis |
|---|---|---|
| § 142 Abs 1 bis 6, 8 | § 12, § 26 | gleich, `GlBG.Rechtsfolgen` |
| § 142 Abs 9 | § 12 Abs 12, § 26 Abs 12 | gleich, `GlBG.Rechtsfolgen.beweislast` |
| § 143 Abs 1 | § 15, § 29 | Für die Belästigung wegen eines Grundes nach § 134 Abs 2 nennt § 143 keine Frist (§ 29 GlBG: ein Jahr): **abweichend**, `lag_frist` |
| § 143 Abs 2 bis 5 | § 15 Abs 1a bis 4 | 14 Tage und sechs Monate, Hemmung mit drei Monaten Restfrist |
| § 150 | § 10, § 24 | Strafe bis 360 € ohne vorherige Ermahnung: **abweichend**, `lag_ausschreibungStrafeCent`. Das GlBG ermahnt Arbeitgeber beim ersten Verstoß immer, Arbeitsvermittler nur bei fehlender Entgeltangabe |

## Annahmen und Lesarten

1. Die Verschiebung eines freien letzten Tages wählt der Aufrufer (`GlBG.Fristen.Verschiebung`).
2. Für die Belästigung wegen eines Grundes nach § 134 Abs 2 wird keine Frist erfunden: Das Ergebnis ist keine Frist (`none`). Ob § 143 Abs 1 Satz 3 analog anzuwenden ist oder die Verjährung gilt, ist offen.
3. Die dreijährige Verjährung nach § 1486 ABGB hat im Gesetz keinen eigenen Beginn.

## Nicht modelliert

* `@nicht-modelliert 20011524/p142/abs11: Maßstab für die Höhe der Entschädigung, Ermessen des Gerichts.`
* `@nicht-modelliert 20011524/p145/abs1: Zuständigkeit der Länder.`
* `@nicht-modelliert 20011524/p145/abs2: Aufgabe der Gleichbehandlungsstelle ohne Rechtsfolge im Einzelfall.`
* `@nicht-modelliert 20011524/p145/abs3/satz1: Gutachten.`
* `@nicht-modelliert 20011524/p145/abs3/satz2: Gutachten.`
* `@nicht-modelliert 20011524/p146/abs1/satz1: Prüfauftrag.`
* `@nicht-modelliert 20011524/p146/abs1/satz2: Aufforderung ist Ermessen.`
* `@nicht-modelliert 20011524/p146/abs2/satz1: Vertretung.`
* `@nicht-modelliert 20011524/p146/abs2/satz2: Beiziehung einer NGO.`
* `@nicht-modelliert 20011524/p146/abs2/satz3: Belehrungspflicht.`
* `@nicht-modelliert 20011524/p146/abs4/satz1: Berichtsaufforderung ist Ermessen.`
* `@nicht-modelliert 20011524/p146/abs4/satz2: Inhalt des Berichts.`
* `@nicht-modelliert 20011524/p147/abs1: Beratungsauftrag.`
* `@nicht-modelliert 20011524/p147/abs2: Auftrag an die Landesgesetzgebung.`
* `@nicht-modelliert 20011524/p147/abs4: Betretungsrecht.`
* `@nicht-modelliert 20011524/p147/abs5: Mitwirkung des Betriebsrats.`
* `@nicht-modelliert 20011524/p148/t1: Veröffentlichung.`
* `@nicht-modelliert 20011524/p149/t1: Auskunftspflicht.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 142 bis 150 LAG (Ersatzbeträge, Fristen, Benachteiligungsverbot, Strafe) | `lag_belaestigung_andere_ohne_frist`, `lag_fristen_grenzen`, `lag_strafe_sofort`

namespace AustrianLawLean.LAG.GleichbehandlungFolgen

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.GlBG

/-- § 142 Abs 1: Ersatzrahmen bei nicht begründetem Arbeitsverhältnis.
    @key 20011524/p142/abs1/satz1, 20011524/p142/abs1/satz2, 20011524/p142/abs1/z1, 20011524/p142/abs1/z2 -/
def lag_einstellungRahmen (haetteStelleErhalten nurVerweigerungBewiesen : Wertung) (monatsentgeltCent : Nat) : Rechtsfolgen.Rahmen :=
  Rechtsfolgen.einstellung haetteStelleErhalten nurVerweigerungBewiesen monatsentgeltCent

/-- § 142 Abs 5: Ersatzrahmen beim verweigerten Aufstieg.
    @key 20011524/p142/abs5/satz1, 20011524/p142/abs5/satz2, 20011524/p142/abs5/z1, 20011524/p142/abs5/z2 -/
def lag_aufstiegRahmen (waereAufgestiegen nurVerweigerungBewiesen : Wertung) (entgeltdifferenzMonatlichCent : Nat) : Rechtsfolgen.Rahmen :=
  Rechtsfolgen.aufstieg waereAufgestiegen nurVerweigerungBewiesen entgeltdifferenzMonatlichCent

/-- § 142 Abs 2, 3, 4, 6 und 7: Was kann je Bereich verlangt werden?
    @key 20011524/p142/abs2, 20011524/p142/abs3, 20011524/p142/abs4, 20011524/p142/abs6, 20011524/p142/abs7/satz1, 20011524/p142/abs7/satz2, 20011524/p142/abs7/satz3 -/
def lag_anspruch (b : Tatbestaende.Bereich) : Rechtsfolgen.Anspruch := b.anspruch

/-- § 142 Abs 8: Entschädigung bei Belästigung, mindestens 1 000 Euro, wenn der Nachteil nicht nur in einer Vermögenseinbuße besteht. Der Arbeitgeber haftet nur, wenn er selbst belästigt oder die Abhilfe unterlässt.
    @key 20011524/p142/abs8/satz1, 20011524/p142/abs8/satz2 -/
def lag_belaestigungRahmen (nichtNurVermoegen : Wertung) : Rechtsfolgen.Rahmen :=
  Rechtsfolgen.belaestigung nichtNurVermoegen

/-- § 142 Abs 9: Beweislast. Glaubhaftmachen ist noch keine Diskriminierung: Fehlt der Gegenbeweis, ist sie festgestellt; bleibt er offen, ist der Ausgang offen.
    @key 20011524/p142/abs9/satz1, 20011524/p142/abs9/satz2, 20011524/p142/abs9/satz3 -/
def lag_beweislast (glaubhaftGemacht beklagterBeweist : Wertung) : Rechtsfolgen.Ausgang :=
  Rechtsfolgen.beweislast glaubhaftGemacht beklagterBeweist

/-- § 142 Abs 10: Bei Mehrfachdiskriminierung ist darauf Bedacht zu nehmen; ein Zuschlag ist nicht beziffert. Ergibt, ob die Bemessung die Mehrfachdiskriminierung berücksichtigen muss.
    @key 20011524/p142/abs10 -/
def lag_mehrfachZuBeruecksichtigen (gruende : Nat) : Bool := decide (1 < gruende)

/-- Die Ansprüche, für die § 143 eine Frist nennt. -/
inductive FristArt
  | einstellungOderBefoerderung
  | belaestigung (art : GlBG.Belaestigung.Art)
  | entgeltSozialleistungArbeitsbedingungen
  | anfechtungOderFeststellung
  | ersatzBeiHinnahme
  deriving DecidableEq, Repr

/-- § 143 Abs 1 und 2: Die Frist je Anspruch; `none` für die Belästigung wegen eines Grundes nach § 134 Abs 2, weil § 143 Abs 1 sie nicht nennt.
    @key 20011524/p143/abs1/satz1, 20011524/p143/abs1/satz3, 20011524/p143/abs1/satz4, 20011524/p143/abs2/satz1, 20011524/p143/abs2/satz2 -/
def lag_frist : FristArt → Option GlBG.Beendigung.Frist
  | .einstellungOderBefoerderung => some (.monate 6)
  | .belaestigung .sexuell => some (.monate 36)
  | .belaestigung .geschlechtsbezogen => some (.monate 12)
  | .belaestigung .andererGrund => none
  | .entgeltSozialleistungArbeitsbedingungen => some (.monate 36)
  | .anfechtungOderFeststellung => some (.tage 14)
  | .ersatzBeiHinnahme => some (.monate 6)

/-- § 143 Abs 1 Satz 2 und Abs 2: Letzter Tag ab Ereignis (Ablehnung, Zugang oder Ablauf der Befristung). Bei Belästigung und Verjährung nennt das Gesetz keinen Beginn; der Aufrufer muss ihn liefern.
    @key 20011524/p143/abs1/satz2 -/
def lag_fristEnde (a : FristArt) (ereignis : Datum) (v : GlBG.Fristen.Verschiebung) (k : Grundlagen.Fristende.Fristkalender) : Option Grundlagen.Fristende.Ende :=
  (lag_frist a).map (fun f => GlBG.Fristen.ende v k f ereignis)

/-- Das Ergebnis der Hemmung: § 143 nennt keine Frist (ob eine andere gilt, ist offen), eine Reihenfolge, zu der das Gesetz nichts sagt, oder das Fristende. -/
inductive Hemmung
  | nichtGenannt
  | unklareReihenfolge
  | ende (e : Grundlagen.Fristende.Ende)
  deriving DecidableEq, Repr

/-- § 143 Abs 3 und 4: Ende mit Hemmung durch Antrag oder amtswegiges Verfahren der Gleichbehandlungsstelle, mindestens drei Monate ab Zustellung (bei kürzerer Frist diese). `unklareReihenfolge`, wenn der Antrag vor dem Ereignis oder die Zustellung vor dem Antrag liegt; darüber sagt das Gesetz nichts.
    @key 20011524/p143/abs3, 20011524/p143/abs4/satz1, 20011524/p143/abs4/z1, 20011524/p143/abs4/z2, 20011524/p143/abs4/s1/satz1, 20011524/p143/abs4/s1/satz2, 20011524/p143/abs4/s1/satz3 -/
def lag_fristEndeMitHemmung (a : FristArt) (ereignis : Datum) (antragTag zustellTag : AustrianLawLean.AVG.Fristen.Tag)
    (v : GlBG.Fristen.Verschiebung) (k : Grundlagen.Fristende.Fristkalender) : Hemmung :=
  match lag_frist a with
  | none => .nichtGenannt
  | some f =>
    if antragTag < ereignis.toTag || zustellTag < antragTag then .unklareReihenfolge
    else .ende (GlBG.Fristen.endeMitHemmung v k f ereignis antragTag zustellTag)

/-- § 143 Abs 5: Wird der Anspruch auch auf Behinderung gestützt, ist zuerst zu schlichten.
    @key 20011524/p143/abs5/satz1, 20011524/p143/abs5/satz2 -/
def lag_klagbar (auchBehinderung schlichtungDurchgefuehrt : Wertung) : Wertung :=
  GlBG.Fristen.klagbar auchBehinderung schlichtungDurchgefuehrt

/-- Wer reagiert benachteiligt wird. -/
inductive Betroffener
  | beschwerdefuehrer
  | zeugeOderAuskunftsperson
  | unterstuetzer
  | unbeteiligt
  deriving DecidableEq, Repr

/-- § 144: Ist die Reaktion des Arbeitgebers auf eine Beschwerde oder ein Verfahren verboten? `reaktionAufBeschwerde` ist die Kausalität. Ein Vertauschen der beiden Wertungen ändert nichts, dieser Mutant ist gleichwertig.
    @key 20011524/p144/t1/satz1, 20011524/p144/t1/satz2, 20011524/p144/t1/satz3 -/
def lag_benachteiligungVerboten (b : Betroffener) (benachteiligt reaktionAufBeschwerde : Wertung) : Wertung :=
  match b with
  | .unbeteiligt => .nein
  | _ => Wertung.und benachteiligt reaktionAufBeschwerde

/-- § 146 Abs 3: Darf eine kollektivvertragsfähige Körperschaft, die Anwältin, der Anwalt oder die beauftragte Person die gerichtliche Feststellung begehren? Erst, wenn die Aufforderung nicht befolgt wurde.
    @key 20011524/p146/abs3 -/
def lag_feststellungsklageBefugt (aufgefordert befolgt : Bool) : Bool := aufgefordert && !befolgt

/-- § 147 Abs 3: Muss die Stelle von Amts wegen ein Verfahren einleiten? Nur wenn Vermutung und Glaubhaftmachung zusammenkommen. Ein Vertauschen der beiden Wertungen ändert nichts, dieser Mutant ist gleichwertig.
    @key 20011524/p147/abs3 -/
def lag_amtswegigesVerfahren (vermutung glaubhaft : Wertung) : Wertung := Wertung.und vermutung glaubhaft

/-- § 150: Höchste Geldstrafe in Cent für einen Verstoß gegen § 140, nur auf Antrag. Eine Ermahnung beim ersten Mal sieht § 150 nicht vor; ob die Behörde nach dem VStG von der Strafe absieht, bleibt offen.
    @key 20011524/p150/t1 -/
def lag_ausschreibungStrafeCent (verstoss antrag : Bool) : Nat :=
  if verstoss && antrag then 36000 else 0

/-- **Lücke:** Für die Belästigung wegen Alters, Religion usw. nennt § 143 keine Frist, für die sexuelle drei Jahre und die geschlechtsbezogene ein Jahr. -/
theorem lag_belaestigung_andere_ohne_frist :
    lag_frist (.belaestigung .andererGrund) = none ∧
      GlBG.Fristen.Fristart.frist (.belaestigung .andererGrund) = some (.monate 12) ∧
      lag_frist (.belaestigung .sexuell) = some (.monate 36) ∧
      lag_frist (.belaestigung .geschlechtsbezogen) = some (.monate 12) := by decide

/-- **Abweichung vom GlBG:** § 150 droht die Strafe ohne vorherige Ermahnung an, auch beim ersten Verstoß. -/
theorem lag_strafe_sofort :
    lag_ausschreibungStrafeCent true true = 36000 ∧ lag_ausschreibungStrafeCent true false = 0 ∧
      lag_ausschreibungStrafeCent false true = 0 := by decide

/-- **Grenzfälle der Fristen:** Ablehnung am 10. März 2026 → sechs Monate enden am 10. September 2026; ein freier Tag verschiebt sich nach der Regel. Anfechtung binnen 14 Tagen ab Zugang am 10. März 2026 → 24. März 2026. -/
theorem lag_fristen_grenzen :
    lag_fristEnde .einstellungOderBefoerderung ⟨2026, 3, 10⟩ .zivilrecht Grundlagen.Fristende.argKalender =
        some (.am (AustrianLawLean.AVG.Fristen.tagNr 2026 9 10)) ∧
      lag_fristEnde .anfechtungOderFeststellung ⟨2026, 3, 10⟩ .zivilrecht Grundlagen.Fristende.argKalender =
        some (.am (AustrianLawLean.AVG.Fristen.tagNr 2026 3 24)) ∧
      lag_fristEnde (.belaestigung .andererGrund) ⟨2026, 3, 10⟩ .zivilrecht Grundlagen.Fristende.argKalender = none := by
  decide +kernel

/-- **Grenzfälle Ersatz:** zwei Monatsentgelte mindestens, höchstens 500 Euro wenn nur die Berücksichtigung verweigert wurde, 1 000 Euro bei Belästigung. -/
theorem lag_betraege_grenzen :
    lag_einstellungRahmen .ja .offen 200000 = .mindestens 400000 ∧
      lag_einstellungRahmen .nein .ja 200000 = .hoechstens 50000 ∧
      lag_aufstiegRahmen .ja .offen 30000 = .mindestens 90000 ∧
      lag_belaestigungRahmen .ja = .mindestens 100000 ∧
      lag_beweislast .ja .nein = .festgestellt ∧ lag_beweislast .ja .offen = .offen ∧
      lag_beweislast .nein .nein = .nichtFestgestellt ∧
      lag_benachteiligungVerboten .zeugeOderAuskunftsperson .ja .ja = .ja ∧
      lag_benachteiligungVerboten .unbeteiligt .ja .ja = .nein ∧
      lag_feststellungsklageBefugt true true = false := by decide

/-- **Hemmung vor dem Ereignis:** Antrag einen Tag vor dem Ereignis bleibt unklar, am Tag des Ereignisses und am letzten Tag wird gehemmt, einen Tag nach dem Ende nicht mehr; ebenso die Zustellung vor dem Antrag. -/
theorem lag_hemmung_grenzen :
    let e : Datum := ⟨2026, 3, 10⟩
    let t := AustrianLawLean.AVG.Fristen.tagNr
    let h (a z : AustrianLawLean.AVG.Fristen.Tag) :=
      lag_fristEndeMitHemmung .einstellungOderBefoerderung e a z .zivilrecht Grundlagen.Fristende.argKalender
    h (t 2026 3 9) (t 2026 4 1) = .unklareReihenfolge ∧ h (t 2026 3 10) (t 2026 3 9) = .unklareReihenfolge ∧
      h (t 2026 3 10) (t 2026 3 10) = .ende (.am (t 2026 9 10)) ∧
      h (t 2026 9 10) (t 2026 10 1) = .ende (.am (t 2027 1 4)) ∧
      h (t 2026 9 11) (t 2026 10 1) = .ende (.am (t 2026 9 10)) := by
  decide +kernel

/-- Mehrfachdiskriminierung ab zwei Gründen, und die drei Fristen in Monaten. -/
theorem lag_frist_werte :
    lag_mehrfachZuBeruecksichtigen 1 = false ∧ lag_mehrfachZuBeruecksichtigen 2 = true ∧
      lag_frist .entgeltSozialleistungArbeitsbedingungen = some (.monate 36) ∧
      lag_frist .ersatzBeiHinnahme = some (.monate 6) ∧
      lag_fristEndeMitHemmung (.belaestigung .andererGrund) ⟨2026, 3, 10⟩ 0 0 .zivilrecht
        Grundlagen.Fristende.argKalender = .nichtGenannt := by decide

/-- Klage bei Behinderung, Benachteiligung, Feststellungsklage und amtswegiges Verfahren an Fällen. -/
theorem lag_verfahren_faelle :
    lag_klagbar .ja .nein = .nein ∧ lag_klagbar .nein .nein = .ja ∧
      lag_benachteiligungVerboten .unterstuetzer .ja .nein = .nein ∧
      lag_benachteiligungVerboten .unterstuetzer .ja .ja = .ja ∧
      lag_feststellungsklageBefugt true false = true ∧ lag_feststellungsklageBefugt false false = false ∧
      lag_amtswegigesVerfahren .ja .nein = .nein ∧ lag_amtswegigesVerfahren .ja .ja = .ja := by decide

end AustrianLawLean.LAG.GleichbehandlungFolgen
