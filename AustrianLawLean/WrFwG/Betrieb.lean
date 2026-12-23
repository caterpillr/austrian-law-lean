import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Feuerwehrgesetz: Betriebsfeuerwehren (Fristen), Kostentragung und Strafrahmen

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20000067, Wiener Feuerwehrgesetz, W-FWG,
zuletzt geändert durch LGBl. Nr. 43/2025). Dokumentnummern je Bestimmung in Klammern.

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
  Wochen festzusetzen. Bei besonders erschwerenden Umständen kann an Stelle der Geldstrafe eine Freiheitsstrafe bis zum obigen Ausmaß
  verhängt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "W-FWG §5" --gericht Vwgh` (0 Treffer) und `ris.py judikatur --suchworte "Feuerwehr Kostenersatz Einsatz" --gericht Justiz` (0 Treffer); zu §§ 14 bis 16 W-FWG wurde nichts gefunden (die Abkürzung, unter der das RIS die Norm führt, kann abweichen). Am 22. Dezember 2026 zusätzlich beim OGH (Rechtssätze) mit den Suchworten ‚Feuerwehr Kostenersatz‘ und ‚Feuerwehreinsatz Kosten‘ gesucht: keine Treffer, und beim VwGH zur Norm `FeuerwehrG Wr §15`: sieben Treffer (1966 bis 1984). Gelesene Rechtssätze (wo keine ECLI steht, nennt die RIS-Seite keine):

* VwGH 27. 3. 1984, 83/05/0009 (RIS `JWR_1983050009_19840327X01`), zum ‚Wiener FeuerwehrG‘ in der damaligen Fassung: »Nur in diesen Fällen, in denen nach § 15 Abs 2 grundsätzlich Kostenlosigkeit vorgesehen ist, kann nach § 15 Abs 4 bei vorsätzlicher oder grob fahrlässiger Herbeiführung ein Kostenersatz vorgeschrieben werden.« Ebenda zum Notstand: »Als öffentlicher Notstand kann dabei nur angesehen werden, was eine Gemeingefahr herbeigeführt hat, wie Erdbeben, Überschwemmungen udgl.« Das Modell folgt dem (`ersatzMoeglich`).
* VwGH 18. 11. 1966, 0925/66: Vorsatz oder grobe Fahrlässigkeit ist erst zu prüfen, wenn die Verursachung feststeht (die Eingabe `vorsatzOderGrobeFahrlaessigkeit` meint beides zusammen). VwGH 7. 9. 1979, 0539/79 (ECLI:AT:VWGH:1979:1979000539.X01): Die Haftung richtet sich gegen den Verursacher; ein Dritter haftet nur nach anderen Bestimmungen.
* VwGH 21. 10. 1977, 0612/77: Eine Feuerwehrgebühr für eine Hilfeleistung setzt ein Ersuchen voraus (nicht modelliert: `Kosten.gebuehrMoeglich` sagt nur, dass der Gemeinderat eine Gebühr festsetzen kann, nicht, wer sie schuldet).
* VwGH 3. 10. 1978, 1549/78: Das Entfernen eines verkehrsbehindernd abgestellten Fahrzeugs ist eine Maßnahme nach § 89a StVO; deren Kosten richten sich nach der StVO, nicht nach dem Feuerwehrgesetz (nicht modelliert).

## Spannungen

### Kostenersatz bei Verschulden nur in den Fällen der Kostenlosigkeit
**Art:** Höchstgericht

**Wortlaut:** § 15 Abs 4 W-FWG „Wurde eine Feuerwehraktion durch vorsätzliches oder grob fahrlässiges Verhalten einer Person verursacht“ (`LWI40012579`); eine Beschränkung auf die Fälle des Abs 2 steht dort nicht.

**Rechtsprechung:** VwGH 27. 3. 1984, 83/05/0009 (damalige Fassung): »Nur in diesen Fällen, in denen nach § 15 Abs 2 grundsätzlich Kostenlosigkeit vorgesehen ist, kann nach § 15 Abs 4 bei vorsätzlicher oder grob fahrlässiger Herbeiführung ein Kostenersatz vorgeschrieben werden.«

Ob § 15 Abs 2 und 4 damals ebenso lauteten wie heute, ist nicht geprüft.

**Modell:** folgt der Entscheidung: Bei `Hilfeleistung.sonstige` trägt Verschulden keinen Ersatz (`ersatz_verschulden_sonstige_nein`). Zum missbräuchlichen Herbeirufen (§ 15 Abs 4 Satz 2) sagt der Rechtssatz nichts.

## Befunde

* **Die Fristen des § 14 sind Wochenfristen (`fristen_grenzen`, `fristen_feiertag`):** vier Wochen sind 28 Tage, acht Wochen 56 Tage (**Lesart**). Ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, sagt das Gesetz nicht: Dazwischen ist das Ergebnis `offen`.
  Den Beginn der Anzeigefrist nennt § 14 Abs 2 nicht; das Modell nimmt den Tag der Absicht als **Lesart**.
* **Die Strafrahmen sind gestaffelt (`strafrahmen_beispiele`):** Das Verhalten nach §§ 3a, 3b, 3c wird bis 21 000 Euro, die Verletzung der
  Betriebsfeuerwehr-Pflichten bis 3 600 Euro und die Verletzung der Mitgliederpflichten bis 420 Euro bestraft; die Ersatzfreiheitsstrafe
  beträgt bei den drei modellierten Übertretungen höchstens sechs, zwei und zwei Wochen (`ersatzfreiheit_beispiele`). Bei den Mitgliederpflichten
  kann bei besonders erschwerenden Umständen statt der Geldstrafe eine Freiheitsstrafe bis zum selben Ausmaß verhängt werden (§ 16 Abs 2 Satz 2; nicht modelliert).
* **Kostenlos bleibt die Hilfe bei Brand, Notstand, Zwangslage und Leichenbergung:** Für jede andere Hilfeleistung kann
  der Gemeinderat eine Gebühr festsetzen; wie hoch, sagt das Gesetz nicht und das Modell auch nicht (`Kosten.gebuehrMoeglich`). Kostenlos heißt das vorbehaltlich des § 15 Abs 4: Wer die Aktion vorsätzlich oder grob fahrlässig verursacht oder die Feuerwehr missbräuchlich ruft, kann trotzdem zum Ersatz herangezogen werden (`ersatzMoeglich`); wegen Verschuldens nach VwGH 83/05/0009 aber nur in den Fällen des Abs 2 (`ersatz_verschulden_sonstige_nein`).
* **Der Umfang des Ersatzes hängt vom Grund ab (`ersatz_beispiele`):** Bei vorsätzlicher oder grob fahrlässiger Verursachung können „alle Kosten“ auferlegt werden, bei missbräuchlichem Herbeirufen nur „die Kosten der Ausrückung“ (§ 15 Abs 4); „kann“ ist Ermessen der Behörde.

## Nicht modelliert

* § 14 Abs 1, 4 bis 8, 10, 11 und 13 (Eintragung ins Feuerwehrregister, Datenverarbeitung, Streichung, Überprüfung vor Ort, Anhörung, Dienstgrade),
  § 14a (Inhalt des Einsatz- und Gefahrenabwehrkonzepts), § 15 Abs 1 und 5, § 16 Abs 3, §§ 17 bis 19.
* Die Gesamtfassung des W-FWG (Stand 13. Dezember 2026) enthält keine Übergangsbestimmungen; die Höhe der Gebühr nach § 15 Abs 3; die Ersatzfreiheitsstrafe
  im Einzelfall; die Freiheitsstrafe statt der Geldstrafe (§ 16 Abs 2 Satz 2); ob das Fristende nach § 14 Abs 9 und 12 bei einem freien Tag rückt; was „wesentlich“, „vorsätzlich“ und „grob fahrlässig“ bedeutet (hier Parameter).

**Geltung:** § 14 (und § 16) gelten in dieser Fassung seit 1. November 2025, § 15 seit 14. April 2018; für Fristen mit Auslöser vor dem 1. November 2025 antwortet das Modell `offen`, für frühere Sachverhalte der §§ 15 und 16 ist keine Aussage gemeint.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 14 bis 16 W-FWG | `ersatz_alle_dann_ausrueckung`, `fristen_feiertag`

namespace AustrianLawLean.WrFwG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der Geltung der modellierten Fassung (Wiener Feuerwehrgesetz § 14, Fassung seit 1. November 2025). Für Sachverhalte davor antwortet das Modell nicht. -/
def giltAb : Datum := ⟨2025, 11, 1⟩

/-! ## § 14: Fristen der Betriebsfeuerwehr -/

/-- § 14 Abs 2 Satz 1, Abs 9 Satz 2, Abs 12: „binnen vier Wochen“. **Lesart:** 28 Tage; der rechnerisch letzte Tag ist der Tag, der 28 Tage nach dem
    Auslöser liegt. -/
def vierWochenEnde (ausloeser : Datum) : Datum := Datum.plusTage ausloeser 28

/-- § 14 Abs 3 Satz 2: „binnen acht Wochen ab Vorlage der vollständigen Unterlagen“. **Lesart:** 56 Tage nach der Vorlage. -/
def achtWochenEnde (vorlage : Datum) : Datum := Datum.plusTage vorlage 56

/-- § 14 Abs 2: Ist die Anzeige am `tag` rechtzeitig? Rechnerisch spätestens am 28. Tag; ein Ende an einem freien Tag kann auf den nächsten Werktag rücken (offen). -/
def anzeigeRechtzeitig (ausloeser tag : Datum) : Wertung :=
  if Datum.lt ausloeser giltAb then .offen else rechtzeitigMitOderOhneVerschiebung (vierWochenEnde ausloeser) tag

/-- § 14 Abs 3: Ist der Untersagungsbescheid am `bescheid` rechtzeitig (binnen acht Wochen ab Vorlage)? Verschiebung offen wie oben. -/
def untersagungRechtzeitig (vorlage bescheid : Datum) : Wertung :=
  if Datum.lt vorlage giltAb then .offen else rechtzeitigMitOderOhneVerschiebung (achtWochenEnde vorlage) bescheid

/-- § 14 Abs 9 Satz 1: Spätester Tag der nächsten Evaluierung: „spätestens jedoch alle fünf Jahre“. **Lesart:** am fünften Jahrestag der letzten Evaluierung (Klemmregel für den
    29. Februar). -/
def naechsteEvaluierungSpaetestens (letzte : Datum) : Datum := Datum.plusJahre letzte 5

/-- Ausgewiesen (entfaltet die Definition): Vier Wochen sind 28, acht Wochen 56 Tage. -/
theorem wochenfrist_28_56 (d : Datum) :
    Datum.toTag (vierWochenEnde d) = Datum.toTag d + 28 ∧ Datum.toTag (achtWochenEnde d) = Datum.toTag d + 56 :=
  ⟨Datum.toTag_plusTage d 28, Datum.toTag_plusTage d 56⟩

example := wochenfrist_28_56 ⟨2026, 2, 2⟩

/-- Ausgewiesen (entfaltet die Definition): Die Frist der Behörde nach Abs 3 ist doppelt so lang wie die der Betreiberin nach Abs 2. -/
theorem untersagung_doppelt (d : Datum) :
    Datum.toTag (achtWochenEnde d) - Datum.toTag d = 2 * (Datum.toTag (vierWochenEnde d) - Datum.toTag d) := by
  have h := wochenfrist_28_56 d
  omega

example := untersagung_doppelt ⟨2026, 2, 2⟩

/-- Beispiel (beide Seiten der Grenze): Ist am 2. Februar 2026 die Absicht gefasst, ist die Anzeige am 2. März 2026 noch, am 3. März 2026 nicht mehr
    rechtzeitig; der Bescheid zur Vorlage vom 2. Februar 2026 ist am 30. März 2026 noch, am 31. März 2026 nicht mehr rechtzeitig. -/
theorem fristen_grenzen :
    anzeigeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 3⟩ = .nein ∧
    untersagungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ untersagungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 31⟩ = .nein ∧
    anzeigeRechtzeitig ⟨2025, 10, 31⟩ ⟨2025, 11, 3⟩ = .offen ∧ anzeigeRechtzeitig ⟨2025, 11, 1⟩ ⟨2025, 11, 3⟩ = .ja ∧
    untersagungRechtzeitig ⟨2025, 10, 31⟩ ⟨2025, 11, 3⟩ = .offen ∧ untersagungRechtzeitig ⟨2025, 11, 1⟩ ⟨2025, 11, 3⟩ = .ja := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiel (Ende am Feiertag): Ist die Absicht am 27. November 2026 gefasst, ist der 28. Tag der 25. Dezember (Feiertag): Anzeige am 25. `ja`, am 28. (Montag) `offen`, am 29. `nein`. -/
theorem fristen_feiertag :
    anzeigeRechtzeitig ⟨2026, 11, 27⟩ ⟨2026, 12, 25⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 11, 27⟩ ⟨2026, 12, 28⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2026, 11, 27⟩ ⟨2026, 12, 29⟩ = .nein := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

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
  /-- Anderer öffentlicher Notstand: nur, »was eine Gemeingefahr herbeigeführt hat, wie Erdbeben, Überschwemmungen udgl.« (VwGH 83/05/0009); die Einordnung ist Sache des Aufrufers. -/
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

/-- § 15 Abs 2 und 3, vorbehaltlich des Ersatzes nach Abs 4 (`ersatzMoeglich`). -/
def Hilfeleistung.kosten : Hilfeleistung → Kosten
  | .sonstige => .gebuehrMoeglich
  | _ => .kostenlos

/-- Ausgewiesen (entfaltet die Definition): Nur die sonstige Hilfeleistung kann eine Gebühr auslösen. -/
theorem kosten_nur_fuer_sonstige (h : Hilfeleistung) : h.kosten = .gebuehrMoeglich ↔ h = .sonstige := by
  cases h <;> decide

example := kosten_nur_fuer_sonstige .sonstige

/-- Welche Kosten die Behörde auferlegen kann (§ 15 Abs 4). -/
inductive Ersatzumfang where
  /-- „alle Kosten […], die der Stadt Wien dadurch erwachsen sind“ (vorsätzliche oder grob fahrlässige Verursachung). -/
  | alleKosten
  /-- „die Kosten der Ausrückung“ (missbräuchliches Herbeirufen). -/
  | ausrueckung
  deriving DecidableEq, Repr

/-- § 15 Abs 4 (die Eingabe `vorsatzOderGrobeFahrlaessigkeit` meint auch, dass die Verursachung feststeht, VwGH 0925/66): Kann die Verursacherin oder der Verursacher zum Ersatz in diesem Umfang herangezogen werden? Der Ersatz wegen Verschuldens nur bei den in Abs 2 kostenlosen Hilfeleistungen (VwGH 83/05/0009, siehe Dateikopf). Ein `ja` heißt: Die Behörde kann Ersatz vorschreiben (Ermessen nicht modelliert). Der Umfang folgt dem Grund: alle Kosten bei Verschulden, nur die Ausrückung bei Missbrauch.
    Ein `nein` beim Umfang „alle Kosten“ sagt nichts über die Kosten der Ausrückung. -/
def ersatzMoeglich (h : Hilfeleistung) (umfang : Ersatzumfang) (vorsatzOderGrobeFahrlaessigkeit missbraeuchlichesHerbeirufen : Wertung) : Wertung :=
  let verschulden := match h with
    | .sonstige => .nein
    | _ => vorsatzOderGrobeFahrlaessigkeit
  match umfang with
  | .alleKosten => verschulden
  | .ausrueckung => Wertung.oder verschulden missbraeuchlichesHerbeirufen

/-- Befund: Wo alle Kosten auferlegt werden können, können es erst recht die der Ausrückung. -/
theorem ersatz_alle_dann_ausrueckung (h : Hilfeleistung) (v m : Wertung) :
    ersatzMoeglich h .alleKosten v m = .ja → ersatzMoeglich h .ausrueckung v m = .ja := by
  cases h <;> cases v <;> cases m <;> decide

example := ersatz_alle_dann_ausrueckung .brand .ja .nein

/-- Befund (VwGH 83/05/0009): Bei einer Hilfeleistung, die nicht unter § 15 Abs 2 fällt, trägt auch feststehendes Verschulden keinen Ersatz aller Kosten. -/
theorem ersatz_verschulden_sonstige_nein (v m : Wertung) : ersatzMoeglich .sonstige .alleKosten v m = .nein := by
  cases v <;> cases m <;> decide

example := ersatz_verschulden_sonstige_nein .ja .nein

/-- Lesart des bloßen Wortlauts („Wurde eine Feuerwehraktion durch … verursacht“): dieselben Eingaben wie `ersatzMoeglich`, aber ohne die Beschränkung des Verschuldensersatzes auf § 15 Abs 2. -/
def ersatzNachWortlaut (_h : Hilfeleistung) (umfang : Ersatzumfang) (vorsatzOderGrobeFahrlaessigkeit missbraeuchlichesHerbeirufen : Wertung) : Wertung :=
  match umfang with
  | .alleKosten => vorsatzOderGrobeFahrlaessigkeit
  | .ausrueckung => Wertung.oder vorsatzOderGrobeFahrlaessigkeit missbraeuchlichesHerbeirufen

/-- Spannung am Beispiel: Bei einer sonstigen Hilfeleistung trägt feststehendes Verschulden nach dem bloßen Wortlaut Ersatz, nach VwGH 83/05/0009 (im Modell) nicht. -/
theorem wortlaut_ne_modell : ersatzNachWortlaut .sonstige .alleKosten .ja .nein ≠ ersatzMoeglich .sonstige .alleKosten .ja .nein := by decide

/-- Die zwei Lesarten trennen sich nur bei der sonstigen Hilfeleistung: In den Fällen des § 15 Abs 2 stimmen sie für alle Eingaben überein. -/
theorem lesarten_gleich_bei_abs2 (h : Hilfeleistung) (u : Ersatzumfang) (v m : Wertung) (hh : h ≠ .sonstige) : ersatzNachWortlaut h u v m = ersatzMoeglich h u v m := by
  cases h <;> first | exact absurd rfl hh | (cases u <;> rfl)

example := lesarten_gleich_bei_abs2 .brand .ausrueckung .ja .nein (by decide)

/-- Befund: Bei jeder in § 15 Abs 2 genannten Hilfeleistung trägt feststehendes Verschulden den Ersatz aller Kosten. -/
theorem ersatz_verschulden_abs2_ja (h : Hilfeleistung) (m : Wertung) (hh : h ≠ .sonstige) : ersatzMoeglich h .alleKosten .ja m = .ja := by
  cases h <;> first | exact absurd rfl hh | (cases m <;> decide)

example := ersatz_verschulden_abs2_ja .leichenbergung .nein (by decide)

/-- Beispiel (alle Ausgänge): Bloßer Missbrauch reicht für die Ausrückung (`ja`), nicht für alle Kosten (`nein`); Verschulden beim Brand trägt alle Kosten (`ja`), offenes Verschulden bleibt `offen`. -/
theorem ersatz_beispiele :
    ersatzMoeglich .brand .ausrueckung .nein .ja = .ja ∧ ersatzMoeglich .brand .alleKosten .nein .ja = .nein ∧
    ersatzMoeglich .brand .alleKosten .ja .nein = .ja ∧ ersatzMoeglich .brand .alleKosten .offen .nein = .offen ∧
    ersatzMoeglich .brand .ausrueckung .nein .nein = .nein ∧ ersatzMoeglich .sonstige .ausrueckung .ja .nein = .nein := by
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

/-- Ausgewiesen (Vergleich der Konstanten): Die Strafrahmen sind gestaffelt: Mitgliederpflicht ≤ Betriebsfeuerwehr ≤ Einsatzpflicht. -/
theorem strafrahmen_gestaffelt :
    Uebertretung.mitgliederPflicht.hoechststrafeCent ≤ Uebertretung.betriebsfeuerwehr.hoechststrafeCent ∧
    Uebertretung.betriebsfeuerwehr.hoechststrafeCent ≤ Uebertretung.einsatzPflicht.hoechststrafeCent := by
  decide

/-- Ausgewiesen (entfaltet die Definition): Keine der drei modellierten Übertretungen des § 16 hat eine Ersatzfreiheitsstrafe über sechs Wochen. -/
theorem ersatzfreiheit_hoechstens_sechs_wochen (u : Uebertretung) : u.ersatzfreiheitWochen ≤ 6 := by
  cases u <;> decide

example := ersatzfreiheit_hoechstens_sechs_wochen .betriebsfeuerwehr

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
