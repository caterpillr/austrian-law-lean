import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Feuerwehrgesetz: Betriebsfeuerwehren (Fristen), Kostentragung und Strafrahmen

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20000067, Wiener Feuerwehrgesetz, W-FWG,
zuletzt geändert durch LGBl. Nr. 43/2025; die §§ 14 bis 16 gelten ab dem 1. November 2025). Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 14 Abs 2 Satz 1** (`LWI40017734`): „Die beabsichtigte Aufstellung einer Betriebsfeuerwehr und die wesentliche Änderung der
  Betriebsfeuerwehr sind der Behörde binnen vier Wochen anzuzeigen.“
* **§ 14 Abs 3 Satz 2** (`LWI40017734`): „Ergibt die Prüfung der Unterlagen, dass die Betriebsfeuerwehr nicht den Erfordernissen
  dieses Gesetzes entspricht, hat die Behörde binnen acht Wochen ab Vorlage der vollständigen Unterlagen die Eintragung der
  Betriebsfeuerwehr in das Feuerwehrregister mit schriftlichem Bescheid zu untersagen.“
* **§ 14 Abs 9 Satz 1 und 2** (`LWI40017734`): „Das Einsatz- und Gefahrenabwehrkonzept gemäß Abs. 2 Z 4 ist von der Betriebsinhaberin
  bzw. dem Betriebsinhaber regelmäßig, spätestens jedoch alle fünf Jahre, zu evaluieren. Das Ergebnis der Evaluierung ist der Behörde
  binnen vier Wochen zu übermitteln.“
* **§ 14 Abs 12** (`LWI40017734`): „Gegen die nach dieser Bestimmung ergangenen Bescheide steht der Betriebsinhaberin bzw. dem
  Betriebsinhaber das Recht zu, binnen vier Wochen eine Beschwerde beim Verwaltungsgericht Wien zu erheben.“
* **§ 15 Abs 2 bis 4** (`LWI40012579`): „(2) Die Hilfeleistung der öffentlichen Feuerwehren innerhalb Wiens hat kostenlos zu erfolgen,
  wenn es sich um die Befreiung von Menschen oder Tieren aus einer körperlichen Zwangslage, um Brände oder andere öffentliche
  Notstände oder um die Bergung von Leichen handelt. (3) Es bleibt dem Gemeinderat vorbehalten, für andere als die in Abs. 2
  bezeichneten Hilfeleistungen und Beistellungen (§ 1 Abs. 2) eine Gebühr festzusetzen. (4) Wurde eine Feuerwehraktion durch
  vorsätzliches oder grob fahrlässiges Verhalten einer Person verursacht, so kann diese von der Behörde durch Bescheid zum Ersatz
  aller Kosten herangezogen werden, die der Stadt Wien dadurch erwachsen sind. Ebenso können bei mißbräuchlichem Herbeirufen der
  Feuerwehr der Verursacherin bzw. dem Verursacher die Kosten der Ausrückung auferlegt werden.“
* **§ 16 Abs 1, 1a und 2** (`LWI40017735`, gekürzt): „(1) Wer den Vorschriften der §§ 3a Abs. 1 bis 4, 3b Abs. 2 und 3c dieses Gesetzes
  zuwiderhandelt, begeht eine Verwaltungsübertretung und wird mit Geldstrafen bis zu 21 000 Euro bestraft; für den Fall der
  Uneinbringlichkeit der Geldstrafe ist eine Ersatzfreiheitsstrafe bis zu sechs Wochen festzusetzen. (1a) Wer den Vorschriften des
  § 14 Abs. 2, Abs. 9 oder Abs. 10 Z 2 dieses Gesetzes zuwiderhandelt, begeht eine Verwaltungsübertretung und wird mit einer
  Geldstrafe bis zu 3.600 Euro bestraft; für den Fall der Uneinbringlichkeit der Geldstrafe ist eine Ersatzfreiheitsstrafe bis zu
  zwei Wochen festzusetzen. Ebenso ist zu bestrafen, wer entgegen einer rechtskräftigen Untersagung gemäß § 14 Abs. 3 oder nach
  einer rechtskräftigen Streichung im Feuerwehrregister gemäß § 14 Abs. 8 eine Betriebsfeuerwehr betreibt. (2) Verletzungen der
  Pflichten, die den Mitgliedern einer Freiwilligen Feuerwehr durch dieses Gesetz auferlegt sind, werden als Verwaltungsübertretung
  mit Geldstrafen bis zu 420 Euro bestraft; im Falle der Uneinbringlichkeit der Geldstrafe ist eine Ersatzfreiheitsstrafe bis zu zwei
  Wochen festzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "W-FWG §5" --gericht Vwgh` (0 Treffer) und `ris.py judikatur --suchworte "Feuerwehr Kostenersatz Einsatz" --gericht Justiz` (0 Treffer); zu §§ 14 bis 16 W-FWG wurde nichts gefunden (die Abkürzung, unter der das RIS die Norm führt, kann abweichen). Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Die Fristen des § 14 sind Wochenfristen (`wochenfrist_28_56`):** vier Wochen sind 28 Tage, acht Wochen 56 Tage. Die Untersagungsfrist der
  Behörde ist doppelt so lang wie die Anzeigefrist der Betreiberin (`untersagung_doppelt`). Das ist eine **Lesart** des Wortlauts
  („binnen vier Wochen“ als 28 Tage; ohne Fristverlängerung durch Sonn- und Feiertage).
* **Die Strafrahmen sind gestaffelt (`strafrahmen_gestaffelt`):** Das Verhalten nach §§ 3a, 3b, 3c wird bis 21 000 Euro, die Verletzung der
  Betriebsfeuerwehr-Pflichten bis 3 600 Euro und die Verletzung der Mitgliederpflichten bis 420 Euro bestraft; die Ersatzfreiheitsstrafe
  beträgt jeweils höchstens sechs, zwei und zwei Wochen (`ersatzfreiheit_beispiele`; für alle Übertretungen höchstens sechs: `ersatzfreiheit_hoechstens_sechs_wochen`).
* **Kostenlos bleibt die Hilfe bei Brand, Notstand, Zwangslage und Leichenbergung (`kosten_nur_fuer_sonstige`):** Für jede andere Hilfeleistung kann
  der Gemeinderat eine Gebühr festsetzen; wie hoch, sagt das Gesetz nicht und das Modell auch nicht (`Kosten.gebuehrMoeglich`).
* **Kostenersatz beim Verursacher (`ersatz_bei_vorsatz`):** Wer die Feuerwehraktion vorsätzlich oder grob fahrlässig verursacht, kann zum Ersatz
  herangezogen werden; „kann“ ist Ermessen der Behörde und nicht modelliert.

## Nicht modelliert

* § 14 Abs 1, 4 bis 8, 10, 11 und 13 (Eintragung ins Feuerwehrregister, Datenverarbeitung, Streichung, Überprüfung vor Ort, Anhörung, Dienstgrade),
  § 14a (Inhalt des Einsatz- und Gefahrenabwehrkonzepts), § 15 Abs 1 und 5, § 16 Abs 3, §§ 17 bis 19.
* Das Ende der Frist, wenn es auf einen Samstag, Sonntag oder Feiertag fällt (Verlängerung); die Höhe der Gebühr nach § 15 Abs 3; die Ersatzfreiheitsstrafe
  im Einzelfall; was „wesentlich“, „vorsätzlich“ und „grob fahrlässig“ bedeutet (hier Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrFwG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 14: Fristen der Betriebsfeuerwehr -/

/-- § 14 Abs 2 Satz 1, Abs 9 Satz 2, Abs 12: „binnen vier Wochen“. **Lesart:** 28 Tage; der letzte rechtzeitige Tag ist der Tag, der 28 Tage nach dem
    Auslöser liegt. -/
def vierWochenEnde (ausloeser : Datum) : Datum := Datum.plusTage ausloeser 28

/-- § 14 Abs 3 Satz 2: „binnen acht Wochen ab Vorlage der vollständigen Unterlagen“. **Lesart:** 56 Tage nach der Vorlage. -/
def achtWochenEnde (vorlage : Datum) : Datum := Datum.plusTage vorlage 56

/-- § 14 Abs 2: Die Anzeige am `tag` ist rechtzeitig, wenn sie spätestens am letzten Tag der Vierwochenfrist eingeht. -/
def anzeigeRechtzeitig (ausloeser tag : Datum) : Bool := Datum.le tag (vierWochenEnde ausloeser)

/-- § 14 Abs 3: Die Untersagung ist rechtzeitig, wenn der Bescheid spätestens am letzten Tag der Achtwochenfrist erlassen wird. -/
def untersagungRechtzeitig (vorlage bescheid : Datum) : Bool := Datum.le bescheid (achtWochenEnde vorlage)

/-- § 14 Abs 9 Satz 1: Spätester Tag der nächsten Evaluierung: „spätestens jedoch alle fünf Jahre“. **Lesart:** am fünften Jahrestag der letzten Evaluierung (Klemmregel für den
    29. Februar). -/
def naechsteEvaluierungSpaetestens (letzte : Datum) : Datum := Datum.plusJahre letzte 5

/-- Befund: Vier Wochen sind 28, acht Wochen 56 Tage. -/
theorem wochenfrist_28_56 (d : Datum) :
    Datum.toTag (vierWochenEnde d) = Datum.toTag d + 28 ∧ Datum.toTag (achtWochenEnde d) = Datum.toTag d + 56 :=
  ⟨Datum.toTag_plusTage d 28, Datum.toTag_plusTage d 56⟩

/-- Befund: Die Frist der Behörde nach Abs 3 ist doppelt so lang wie die der Betreiberin nach Abs 2. -/
theorem untersagung_doppelt (d : Datum) :
    Datum.toTag (achtWochenEnde d) - Datum.toTag d = 2 * (Datum.toTag (vierWochenEnde d) - Datum.toTag d) := by
  have h := wochenfrist_28_56 d
  omega

/-- Beispiel (beide Seiten der Grenze): Ist am 2. Februar 2026 die Absicht gefasst, ist die Anzeige am 2. März 2026 noch, am 3. März 2026 nicht mehr
    rechtzeitig; der Bescheid zur Vorlage vom 2. Februar 2026 ist am 30. März 2026 noch, am 31. März 2026 nicht mehr rechtzeitig. -/
theorem fristen_grenzen :
    anzeigeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ = true ∧ anzeigeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 3⟩ = false ∧
    untersagungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 30⟩ = true ∧ untersagungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 31⟩ = false := by
  unfold anzeigeRechtzeitig untersagungRechtzeitig vierWochenEnde achtWochenEnde
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiel: Die Evaluierung vom 29. Februar 2024 ist spätestens am 28. Februar 2029 zu wiederholen; die vom 15. Mai 2026 am 15. Mai 2031. -/
theorem evaluierung_beispiele :
    naechsteEvaluierungSpaetestens ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ ∧ naechsteEvaluierungSpaetestens ⟨2026, 5, 15⟩ = ⟨2031, 5, 15⟩ := by
  unfold naechsteEvaluierungSpaetestens
  constructor <;> decide +kernel

/-! ## § 15: Kosten der Hilfeleistung -/

/-- Art der Hilfeleistung einer öffentlichen Feuerwehr innerhalb Wiens (§ 15 Abs 2 und 3). -/
inductive Hilfeleistung where
  /-- Befreiung von Menschen oder Tieren aus einer körperlichen Zwangslage. -/
  | befreiungZwangslage
  /-- Brand. -/
  | brand
  /-- Anderer öffentlicher Notstand. -/
  | andererNotstand
  /-- Bergung von Leichen. -/
  | leichenbergung
  /-- Jede andere Hilfeleistung oder Beistellung (§ 1 Abs 2 Satz 3), etwa Wasser auspumpen ohne Notstand. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Kostenfolge der Hilfeleistung. -/
inductive Kosten where
  /-- „hat kostenlos zu erfolgen“ (§ 15 Abs 2). -/
  | kostenlos
  /-- Der Gemeinderat kann eine Gebühr festsetzen (§ 15 Abs 3); Höhe und ob er es getan hat, ist nicht modelliert. -/
  | gebuehrMoeglich
  deriving DecidableEq, Repr

/-- § 15 Abs 2 und 3. -/
def Hilfeleistung.kosten : Hilfeleistung → Kosten
  | .sonstige => .gebuehrMoeglich
  | _ => .kostenlos

/-- Befund: Nur die sonstige Hilfeleistung kann eine Gebühr auslösen. -/
theorem kosten_nur_fuer_sonstige (h : Hilfeleistung) : h.kosten = .gebuehrMoeglich ↔ h = .sonstige := by
  cases h <;> decide

/-- § 15 Abs 4: Kann die Verursacherin oder der Verursacher zum Ersatz der Kosten herangezogen werden? „vorsätzliches oder grob fahrlässiges Verhalten“
    (Wertung) oder mißbräuchliches Herbeirufen (Wertung). Ein `ja` heißt: Die Behörde kann Ersatz vorschreiben (Ermessen nicht modelliert). -/
def ersatzMoeglich (vorsatzOderGrobeFahrlaessigkeit missbraeuchlichesHerbeirufen : Wertung) : Wertung :=
  Wertung.oder vorsatzOderGrobeFahrlaessigkeit missbraeuchlichesHerbeirufen

/-- Befund: Ein feststehender Ersatzgrund genügt, auch wenn der andere offen ist. -/
theorem ersatz_bei_vorsatz (m : Wertung) : ersatzMoeglich .ja m = .ja := by
  cases m <;> rfl

/-- Beispiel (alle Ausgänge): beides verneint `nein`, eines offen `offen`, Missbrauch bejaht `ja`. -/
theorem ersatz_beispiele :
    ersatzMoeglich .nein .nein = .nein ∧ ersatzMoeglich .nein .offen = .offen ∧ ersatzMoeglich .nein .ja = .ja := by
  decide

/-! ## § 16: Strafrahmen -/

/-- Eine Verwaltungsübertretung nach § 16. -/
inductive Uebertretung where
  /-- § 3a Abs 1 bis 4, § 3b Abs 2, § 3c: Mitwirkung, Auskunft, missbräuchliche Inanspruchnahme (Abs 1). -/
  | einsatzPflicht
  /-- § 14 Abs 2, 9, 10 Z 2 sowie Betrieb trotz Untersagung oder Streichung (Abs 1a). -/
  | betriebsfeuerwehr
  /-- Verletzung der Mitgliederpflichten (Abs 2). -/
  | mitgliederPflicht
  deriving DecidableEq, Repr

/-- Höchststrafe in Cent. -/
def Uebertretung.hoechststrafeCent : Uebertretung → Nat
  | .einsatzPflicht => 2100000
  | .betriebsfeuerwehr => 360000
  | .mitgliederPflicht => 42000

/-- Höchste Ersatzfreiheitsstrafe in Wochen. -/
def Uebertretung.ersatzfreiheitWochen : Uebertretung → Nat
  | .einsatzPflicht => 6
  | .betriebsfeuerwehr => 2
  | .mitgliederPflicht => 2

/-- Befund: Die Strafrahmen sind gestaffelt: Mitgliederpflicht ≤ Betriebsfeuerwehr ≤ Einsatzpflicht. -/
theorem strafrahmen_gestaffelt :
    Uebertretung.mitgliederPflicht.hoechststrafeCent ≤ Uebertretung.betriebsfeuerwehr.hoechststrafeCent ∧
    Uebertretung.betriebsfeuerwehr.hoechststrafeCent ≤ Uebertretung.einsatzPflicht.hoechststrafeCent := by
  decide

/-- Befund: Keine Ersatzfreiheitsstrafe des § 16 überschreitet sechs Wochen (für alle Übertretungen). -/
theorem ersatzfreiheit_hoechstens_sechs_wochen (u : Uebertretung) : u.ersatzfreiheitWochen ≤ 6 := by
  cases u <;> decide

/-- Beispiel (Ersatzfreiheitsstrafen genau): sechs, zwei und zwei Wochen. -/
theorem ersatzfreiheit_beispiele :
    Uebertretung.einsatzPflicht.ersatzfreiheitWochen = 6 ∧ Uebertretung.betriebsfeuerwehr.ersatzfreiheitWochen = 2 ∧
    Uebertretung.mitgliederPflicht.ersatzfreiheitWochen = 2 := by
  decide

/-- Beispiele (Beträge genau): 21 000, 3 600 und 420 Euro. -/
theorem strafrahmen_beispiele :
    Uebertretung.einsatzPflicht.hoechststrafeCent = 2100000 ∧ Uebertretung.betriebsfeuerwehr.hoechststrafeCent = 360000 ∧
    Uebertretung.mitgliederPflicht.hoechststrafeCent = 42000 := by
  decide

end AustrianLawLean.WrFwG.Betrieb
