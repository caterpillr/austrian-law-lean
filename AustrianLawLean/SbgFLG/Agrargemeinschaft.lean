import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Salzburger Flurverfassungs-Landesgesetz 1973 (SFLG): Agrargemeinschaften, §§ 37 bis 40

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Flurverfassungs-Landesgesetz 1973 (Gesetzesnummer `10000221`), in Kraft am 31. Dezember 2026,
Volltext aus dem nächtlichen Abruf des Projekts (Stand 31. Dezember 2026). Dokumentnummern der Fassung in Kraft seit
1. November 2026: § 37 (`LSB40031573`), § 38 (`LSB40031574`), § 39 (`LSB40031575`), § 40 (`LSB40031576`). § 36 ist hier
nicht gerechnet (nur die Begriffe, die § 37 verwendet). Verfahren vor der Agrarbehörde: § 1 des Agrarverfahrensgesetzes
(`NOR40151826`), damit gelten §§ 32 und 33 AVG (`NOR40254631`).

## Geltungsbeginn

* Alle Funktionen mit einem Stichtag (Tag der Handlung, des Beschlusses oder des Antrags) antworten `offen` für Daten vor dem
  1. November 2026 (`inFassung`). Ob die Vorfassung für diese Tage dasselbe sagt, ist nicht geprüft; das Modell rät nicht.
* § 124 Abs 7 (Übergang zum Gesetz LGBl Nr 93/2026) nennt die geänderten Bestimmungen; § 38 Abs 3, 5 und 6 und § 40 Abs 6
  sind nicht darunter. Die Sperre ist dort also vorsichtiger als nötig. Deutlich anders waren die Zahlen vorher (RIS, Fassung
  vom 1. Oktober 2026): § 39 erfasste auch die Belastung und befreite nur Veräußerungen bis 5 000 m² (`LSB40005050`), § 38
  Abs 8 befreite die Teilung nur bis 2 000 m² (`LSB40005049`), und § 37 hatte die Anerkennung nach Abs 3 nicht (`LSB12002450`).
* Mit dieser Sperre entfällt die COVID-19-Aussetzung vom 22. März bis 30. April 2020: alle Tage davor sind `offen`.

## Lesarten

* **§ 40 Abs 6, Beschluss der Vollversammlung ohne ordnungsgemäße Ladung:** Der Satz sagt „ansonsten drei Monate“, nicht ab
  wann. Das Modell rechnet ab der Beschlussfassung (Lesart).
* **§ 40 Abs 6, Einschränkung der Befugnis:** Der vierte Satz des Absatzes nennt nur die ordnungsgemäß geladenen Mitglieder.
  Für sie gilt: nur wenn anwesend oder vertreten und gegen den Beschluss gestimmt. Für die übrigen Fälle steht dort keine
  Einschränkung (Lesart: keine).
* **Tag der Eingabe:** `tag` ist bei Postaufgabe der Tag der Übergabe an den Zustelldienst zur Übermittlung an die Behörde,
  bei elektronischer Übermittlung der Tag der Versendung an die Behörde, sonst der Tag des Einlangens (§ 33 Abs 3 AVG: Postlauf
  und elektronische Übermittlungszeit werden nicht eingerechnet).
* **§ 38 Abs 4 lit a bis c, Aufzählung:** Der Wortlaut mit „kann“ und „wenn“ nennt die Fälle, in denen eine
  Bewilligung nach Abs 4 möglich ist. Das Modell liest die Aufzählung als erschöpfend: liegt keiner der Fälle vor, ist die
  Absonderung nach Abs 4 nicht möglich (`nein`), andere Wege bleiben außer Betracht.
* **§ 38 Abs 4 lit a und b:** Die Bewilligung ist nicht gebunden („kann“); das Modell gibt dort `offen`, bis die
  Versagungsgründe des Abs 5 geprüft sind.
* **§ 37 Abs 3, „unwidersprochen gutgläubig“:** Das Modell verlangt die Voraussetzungen für den ganzen Zeitraum von 20
  Jahren (Eingabe), nicht nur am Ende.

## Rechtsprechung

* VwGH Ra 2023/07/0149 (23. 11. 2023, ECLI:AT:VWGH:2023:RA2023070149.L01), Rechtssatz zu § 38 Abs 4 und 7: Die Absonderung
  kann nur auf Antrag erfolgen und bedarf zwingend der Bewilligung; der Erwerber des Anteils hat im Absonderungsverfahren
  keine Parteistellung. Das Modell verlangt den Antrag als Voraussetzung (Annahme in `absonderungBewilligt`).
* VwGH Ra 2023/07/0071 (21. 12. 2023, ECLI:AT:VWGH:2023:RA2023070071.L05 und L03) zu § 38 Abs 7 sowie § 40 Abs 5 und 6: Die
  Rechtssätze betreffen Parteistellung und Zuständigkeit für Streitigkeiten; L03 lässt eine Vorstufe in den Verwaltungssatzungen
  zu (siehe `## Spannungen`). Der Volltext ist im Projekt nicht vollständig gelesen; in die Funktionen geht daraus keine Regel ein.
* VwGH Ro 2017/07/0017 (19. 4. 2018, ECLI:AT:VWGH:2018:RO2017070017.J02): Für Beschwerden gegen Beschlüsse der
  Vollversammlung bestimmt sich die örtliche Zuständigkeit nach § 3 AVG (Sitz der Gemeinschaft). Die Beschwerdefrist des
  § 40 Abs 6 ist dort nicht Gegenstand; nicht modelliert.
* Suche (Stand 31. Dezember 2026): Die RIS-Abkürzung „FlVfLG Slbg 1973“ ergibt 96 VwGH-Rechtssätze und 6 LVwG-Rechtssätze.
  Gesichtet sind die ersten zehn VwGH-Treffer; die übrigen 86 VwGH-Treffer und die LVwG-Treffer sind noch nicht gelesen. Die
  Suche mit dem vollen Gesetzestitel und die Entscheidungstexte zu ‚Agrargemeinschaft‘ ergaben dagegen keine Treffer.

## Spannungen

### Vor der Agrarbehörde kann eine Anrufung der Vollversammlung stehen
**Art:** Ergänzung

**Wortlaut:** § 40 Abs 6 erster Satz: „Die Agrarbehörde entscheidet über Beschwerden gegen Beschlüsse und Verfügungen der Vollversammlung oder anderer Organe der Agrargemeinschaft.“ (`LSB40031576`)

**Rechtsprechung:** VwGH Ra 2023/07/0071 (ECLI:AT:VWGH:2023:RA2023070071.L03), 21. 12. 2023: »Allerdings stehen die gesetzlichen Bestimmungen einer Regelung in Verwaltungssatzungen einer Agrargemeinschaft, der zufolge Anordnungen und Beschlüsse des Ausschusses zunächst mit Beschwerde an die Vollversammlung zu bekämpfen sind, bevor der Beschwerdeweg an die Agrarbehörde in Anspruch genommen werden kann, nicht von Vornherein entgegen.«

**Modell:** Die Verwaltungssatzungen sind keine Eingabe. `beschwerdeRechtzeitig` setzt voraus, dass sie keine Vorstufe vorsehen.

## Befunde

* **Der Versagungsgrund entscheidet selbst (`anerkennung_versagung`):** Liegt ein Versagungsgrund
  nach § 38 Abs 5 lit b oder c vor, ist die Anerkennung nach § 37 Abs 3 `nein`, auch wenn die 20 Jahre erfüllt sind. Der Text
  verweist dann auf die Absonderung zu einem angemessenen Preis, die das Modell nicht rechnet.
* **Die Teilung bis 10 000 m² kommt nur unter drei Bedingungen ohne Genehmigung aus (`sbg_teilung_grenze`, `teilung_anteilsrechte`,
  `teilung_baulichkeiten`):** Fläche höchstens 10 000 m², keine Anteilsrechte auf der Trennfläche, keine maßgeblichen Baulichkeiten. Die Regelung über die Mitgliedschaft
  nach § 38 Abs 8 erster Satz bleibt davon unberührt.
* **Veräußerung und Teilung haben verschiedene Grenzen gleicher Zahl (`veraeusserung_grenze`):** § 39 verlangt die Genehmigung
  ab mehr als 10 000 m²; § 38 Abs 8 lässt die Teilung bis höchstens 10 000 m² frei, sofern keine Anteile und keine Baulichkeiten
  dabei sind. Die Grenzen sind nicht dieselben Fälle.
* **Beschwerdefrist von zwei Wochen nach Bekanntwerden (`beschwerde_zwei_wochen`):** Bei einem Beschluss oder einer Verfügung
  außerhalb der Vollversammlung, von dem ein Mitglied am 5. Jänner 2027 erfährt, endet die Frist am 19. Jänner 2027.
* **Endet die Beschwerdefrist an einem Samstag, gilt der nächste Werktag (`sbg_beschwerde_wochenende`):** § 33 Abs 2 AVG gilt vor
  der Agrarbehörde nach § 1 des Agrarverfahrensgesetzes.

## Nicht modelliert

* § 36 (Begriffe der agrargemeinschaftlichen Grundstücke, Körperschaft, Abs 2a, Abs 4 Erklärung durch die Agrarbehörde): Die
  Abgrenzung ist eine Feststellung der Behörde und hier nicht als Regel gerechnet.
* § 37 Abs 1, 1a, 2 (Rechtsfähigkeit, Verwaltungssatzungen, Bindung der Anteilsrechte): keine Rechenregel.
* § 37 Abs 3 zweiter Satz (nach Versagung der Anerkennung die Verbindung mit einer fremden Liegenschaft, ohne die Zustimmungserfordernisse des § 38 Abs 4 lit c zu beachten, und der Antrag des Erwerbers): nicht gerechnet; die Absonderung nach § 38 Abs 4 bleibt bei den Voraussetzungen des Abs 4.
* § 38 Abs 1 und 1a (Feststellung im Verfahren): nur die Frist der Mitteilung und die Unterbrechung sind gerechnet.
* § 38 Abs 6 letzter Satz (Bindung an eine Stammsitzliegenschaft nach der Veräußerung), Abs 7 (Parteien) und Abs 8 vierter bis
  letzter Satz (Übertragung von Anteilsrechten auf die Trennfläche, sinngemäße Anwendung der Abs 4 und 5, Parteien).
* § 40 Abs 6 Satz 5, 6 und 8 (Aufhebung oder Ablehnung, Parteistellung).
* § 124 Abs 7 (Übergang zum Gesetz LGBl Nr 93/2026).
* § 38 Abs 2 (Eintragung im Grundbuch) und Abs 9 (Angebot an die Agrargemeinschaft): die Frist von acht Wochen nach den
  zwei Wochen ist nicht gerechnet, weil unklar ist, ab wann sie läuft.
* § 40 Abs 2 bis 5 und 7 (Auskünfte, Verwalter auf Kosten der Gemeinschaft, Aufhebung von Amts wegen, Streitigkeiten,
  Vollversammlung durch die Behörde): keine Frist und keine Schwelle.
* § 121 bis § 123 (Verweise, Umsetzung, Übergangsbestimmungen): der Übergang der Beschwerdefristen für Beschlüsse vor einer
  früheren Änderung ist nicht gerechnet; die Sperre vor dem 1. November 2026 bleibt die Antwort.
-/
-- Modultabelle: §§ 37 bis 40 SFLG 1973 (Agrargemeinschaften: Anerkennung, Absonderung, Teilung, Veräußerung, Beschwerde) | `sbg_teilung_grenze`, `beschwerde_zwei_wochen`

namespace AustrianLawLean.SbgFLG.Agrargemeinschaft

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung

/-- Der Stichtag als Zahl `JJJJMMTT`: nur eine Ordnung der Tage, kein Kalender. -/
def zahl (d : Datum) : Nat := d.jahr * 10000 + d.monat * 100 + d.tag

/-- Ob das Datum gerechnet wird: ab dem Jahr 2000 (`Datum.toTag` zählt von dort; davor antwortet das Modell `offen` oder `none`). -/
def zaehlbar (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- Die Fassung in Kraft seit 1. November 2026 (Zahl 20261101), siehe Dateikopf. -/
def fassungAb : Nat := 20261101

/-- Das Ergebnis gilt nur für die Fassung ab 1. November 2026; davor `offen`. -/
def inFassung (d : Datum) (w : Wertung) : Wertung := AustrianLawLean.Flurverfassung.Fassung.ausFassung fassungAb (zahl d) w

/-- Die Beschwerdeart nach § 40 Abs 6: ob ein Beschluss der Vollversammlung ergangen ist und ob das Mitglied ordnungsgemäß
geladen war. -/
inductive Beschwerdeart where
  /-- Beschluss oder Verfügung außerhalb der Vollversammlung: zwei Wochen nach Bekanntwerden (§ 40 Abs 6 erster Satz). -/
  | sonst
  /-- Beschluss der Vollversammlung, Mitglied ordnungsgemäß geladen: zwei Wochen ab Beschlussfassung (§ 40 Abs 6 dritter Satz). -/
  | vollversammlungGeladen
  /-- Beschluss der Vollversammlung, Mitglied nicht ordnungsgemäß geladen: drei Monate (§ 40 Abs 6 dritter Satz, „ansonsten“). -/
  | vollversammlungNichtGeladen
  deriving DecidableEq, Repr

/-- Ob ein Mitglied gegen einen Beschluss der Vollversammlung Beschwerde führen darf (§ 40 Abs 6 vierter Satz):
ordnungsgemäß geladene Mitglieder nur, wenn sie anwesend oder vertreten waren und gegen den Beschluss gestimmt haben. Für die
übrigen Fälle keine Einschränkung (Lesart, siehe Dateikopf). Eine Tatsache: beide Angaben sind Eingaben. -/
def beschwerdebefugt (art : Beschwerdeart) (anwesendOderVertreten dagegen : Bool) : Bool :=
  match art with
  | .vollversammlungGeladen => anwesendOderVertreten && dagegen
  | _ => true

/-- Ob eine Handlung am Tag `tag` innerhalb der Frist liegt, die am Tag `beginn` mit dem Ende `rechnerisch` beginnt:
`ja` bis zum nach § 33 Abs 2 AVG verschobenen Ende, danach `nein`. Vor `beginn` und vor dem 1. November 2026 `offen`. -/
def fristRechtzeitig (beginn tag : Datum) (rechnerisch : Datum → Datum) : Wertung :=
  if zaehlbar beginn && zaehlbar tag && Datum.le beginn tag then
    inFassung beginn <|
      Wertung.ofBool (decide (tag.toTag ≤ (fristendeAvg33 (rechnerisch beginn)).toTag))
  else .offen

/-- Ob eine Beschwerde am Tag `tag` rechtzeitig ist, wenn der Beschluss am Tag `ereignis` bekannt wurde oder gefasst wurde
(§ 40 Abs 6). Zwei Wochen nach `ereignis`, außer bei einem Beschluss der Vollversammlung ohne ordnungsgemäße Ladung: drei Monate.
Dort ist `ereignis` die Beschlussfassung; nach deren drei Monaten ist die Antwort `offen`, nicht `nein`, weil der Satz den Beginn
nicht nennt und bei Beginn mit dem Bekanntwerden mehr Zeit bliebe. -/
def beschwerdeRechtzeitig (art : Beschwerdeart) (ereignis tag : Datum) : Wertung :=
  match art with
  | .vollversammlungNichtGeladen =>
    match fristRechtzeitig ereignis tag (fun b => b.plusMonate 3) with
    | .ja => .ja
    | _ => .offen
  | _ => fristRechtzeitig ereignis tag (fun b => b.plusTage 14)

/-- Die Anerkennung nach § 37 Abs 3: Eine Mitgliedschaft oder ein Anteilsrecht, das nicht in rechtskräftigen Verfügungen
konkret bezeichnet ist, wird anerkannt, wenn „seit mindestens 20 Jahren unwidersprochen gutgläubig ausgeübt“ wird und im
Grundbuch ersichtlich ist und keine Versagungsgründe nach § 38 Abs 5 lit b und c vorliegen. Die Zeit von 20 Jahren ist
am Stichtag erfüllt, wenn der Beginn plus 20 Jahre nicht nach dem Stichtag liegt. Ergebnis `nein` heißt hier ‚nicht anerkannt‘: Nur bei einer Versagung nach lit b oder c setzt der Text die Absonderung zu einem
angemessenen Preis an (die das Modell nicht rechnet); bei fehlenden anderen Voraussetzungen ist nur § 37 Abs 3 nicht anwendbar
(mit `nichtVerfuegt = nein` etwa, weil eine Verfügung den Anteil schon bezeichnet). -/
def anerkennung (ausuebungBeginn stichtag : Datum) (nichtVerfuegt unwidersprochen gutglaeubig versagung : Wertung)
    (imGrundbuch : Bool) : Wertung :=
  inFassung stichtag <|
    Wertung.und (Wertung.ofBool (Datum.le (ausuebungBeginn.plusJahre 20) stichtag))
      (Wertung.und (Wertung.ofBool imGrundbuch)
        (Wertung.und nichtVerfuegt (Wertung.und unwidersprochen (Wertung.und gutglaeubig (Wertung.nicht versagung)))))

/-- Die Fälle des § 38 Abs 4, in denen die Absonderung einer Mitgliedschaft von der Stammsitzliegenschaft bewilligt werden kann. -/
inductive Absonderungsfall where
  /-- lit a: das Anteilsrecht wird mit dem Anteil eines anderen Gemeinschaftsmitglieds verbunden. -/
  | mitMitglied
  /-- lit b: das Anteilsrecht erwirbt die Agrargemeinschaft selbst. -/
  | vonGemeinschaft
  /-- lit c: das Anteilsrecht wird mit einer an der Gemeinschaft nicht beteiligten Liegenschaft verbunden. -/
  | anFremde
  /-- Keiner der Fälle lit a bis c. -/
  | keiner
  deriving DecidableEq, Repr

/-- Ob § 38 Abs 4 die Absonderung zulässt, ohne die Versagungsgründe des Abs 5. Bei lit a und b `offen` (die Bewilligung
ist nicht gebunden); bei lit c `nein`, wenn die einfache Mehrheit nicht zustimmt (der Mitglieder; ist eine Vollversammlung
vorgesehen, der anwesenden Mitglieder), sonst `offen`; ohne
einen der Fälle `nein` (Lesart: die Aufzählung ist erschöpfend). -/
def absonderungZulaessig (fall : Absonderungsfall) (mehrheitZustimmt : Wertung) : Wertung :=
  match fall with
  | .mitMitglied => .offen
  | .vonGemeinschaft => .offen
  | .anFremde => (match mehrheitZustimmt with
    | .nein => .nein
    | _ => .offen)
  | .keiner => .nein

/-- Die Versagung nach § 38 Abs 5 (`ja` heißt: zu versagen): lit a Zersplitterung oder Anhäufung zum Nachteil des Zwecks,
lit b Gründe außerhalb der Wirtschaft, lit c keine Verbesserung des Betriebs oder Widerspruch zum Zweck. Lit d ist eine
Tatsache: Weiderechte sind verbunden und werden nicht mit übertragen. -/
def versagung (zersplitterung andereGruende keineVerbesserung : Wertung) (weiderechteVerbunden weiderechteNichtUebertragen : Bool) :
    Wertung :=
  Wertung.oder zersplitterung (Wertung.oder andereGruende
    (Wertung.oder keineVerbesserung (Wertung.ofBool (weiderechteVerbunden && weiderechteNichtUebertragen))))

/-- Ob die Absonderung nach § 38 Abs 3 bis 5 bewilligt wird: zulässig nach Abs 4 und nicht zu versagen nach Abs 5. Der Antrag
des Eigentümers der Stammsitzliegenschaft wird vorausgesetzt (§ 38 Abs 4 erster Satz; VwGH Ra 2023/07/0149). -/
def absonderungBewilligt (stichtag : Datum) (fall : Absonderungsfall) (mehrheitZustimmt : Wertung)
    (versagungErgebnis : Wertung) : Wertung :=
  inFassung stichtag <| Wertung.und (absonderungZulaessig fall mehrheitZustimmt) (Wertung.nicht versagungErgebnis)

/-- Ob die Teilung einer Stammsitzliegenschaft ohne Genehmigung auskommt (§ 38 Abs 8 dritter Satz): Trennfläche höchstens
10 000 m², ohne Anteilsrechte, und ohne Baulichkeiten, die für die Mitgliedschaft maßgeblich sind. `ja`: keine Genehmigung
nötig; `nein`: die Ausnahme greift nicht. -/
def teilungGenehmigungsfrei (stichtag : Datum) (flaecheM2 : Nat) (anteilsrechteAufTrennflaeche : Bool) (baulichkeiten : Wertung) :
    Wertung :=
  inFassung stichtag <|
    if flaecheM2 ≤ 10000 && !anteilsrechteAufTrennflaeche then Wertung.nicht baulichkeiten else .nein

/-- Das Ergebnis einer Veräußerung nach § 39: entweder keine Genehmigung nötig (Fläche höchstens 10 000 m²) oder die Genehmigung
mit `ja` (erteilt), `nein` (zu versagen, wenn die Gefährdung des Wirtschaftsbetriebs oder allgemeine Interessen der
Landeskultur entgegenstehen) oder `offen`. -/
inductive Veraeusserung where
  /-- Keine Genehmigung nötig: die Fläche beträgt höchstens 10 000 m² (§ 39 erster Satz greift nicht). -/
  | keineGenehmigungNoetig
  /-- Vor dem 1. November 2026: die Fassung ist nicht geprüft, das Modell antwortet nicht. -/
  | ungeklaert
  /-- Genehmigung nötig, mit diesem Ergebnis. -/
  | genehmigungNoetig (ergebnis : Wertung)
  deriving DecidableEq, Repr

/-- Die Veräußerung agrargemeinschaftlicher Grundstücke nach § 39: Genehmigung ab „mehr als 10.000 m2“; zu versagen, wenn die
Veräußerung den Wirtschaftsbetrieb der Agrargemeinschaft oder der berechtigten Liegenschaften gefährden würde oder allgemeine
Interessen der Landeskultur dagegensprechen. -/
def veraeusserung (stichtag : Datum) (flaecheM2 : Nat) (betriebGefaehrdet landeskultur : Wertung) : Veraeusserung :=
  if zahl stichtag < fassungAb then .ungeklaert
  else if 10000 < flaecheM2 then
    .genehmigungNoetig (inFassung stichtag (Wertung.nicht (Wertung.oder betriebGefaehrdet landeskultur)))
  else .keineGenehmigungNoetig

/-- Die Bewilligung der Veräußerung oder Belastung walzender Anteile nach § 38 Abs 6: sie ist nur aus den Gründen des Abs 5 zu
versagen. `ja` heißt bewilligt, wenn kein Versagungsgrund vorliegt (Lesart). -/
def walzendBewilligt (stichtag : Datum) (versagungErgebnis : Wertung) : Wertung :=
  inFassung stichtag (Wertung.nicht versagungErgebnis)

/-- § 40 Abs 6 Satz 7: Nach der schriftlichen Ablehnung der weiteren Behandlung wird nur dann mit Bescheid entschieden, wenn der
Beschwerdeführer das binnen zwei Wochen ab Mitteilung der Ablehnung schriftlich begehrt. `schriftlich`: die Form; ohne sie `nein`. -/
def bescheidBegehrenRechtzeitig (mitteilung tag : Datum) (schriftlich : Bool) : Wertung :=
  if !schriftlich then .nein else fristRechtzeitig mitteilung tag (fun b => b.plusTage 14)

/-- Mitteilung nach § 38 Abs 1a im Verfahren von Amts wegen: vier Wochen nach der Verständigung (§§ 32, 33 AVG). -/
def mitteilungRechtzeitig (verstaendigung tag : Datum) : Wertung :=
  fristRechtzeitig verstaendigung tag (fun b => b.plusTage 28)

/-- Das Ende der höchstens einjährigen Unterbrechung nach § 38 Abs 1a, die mit der Mitteilung beginnt. Höchstfrist: beide
Enden gerechnet, dazwischen `offen`, weil offen ist, ob § 33 Abs 2 AVG gilt. `none` (das Modell rechnet nicht) für Mitteilungen
vor dem 1. November 2026 und für Daten vor dem Jahr 2000. -/
def unterbrechungEnde (mitteilung : Datum) : Option Ende :=
  if zaehlbar mitteilung && zahl mitteilung ≥ fassungAb then
    some (Ende.aus (mitteilung.plusJahre 1).toTag (fristendeAvg33 (mitteilung.plusJahre 1)).toTag)
  else none

/-! ## Beispiele und Sätze -/

/-- Die Absonderung ist nach dem Modell nie von selbst `ja`: `ja` braucht die Zulässigkeit nach Abs 4, und die gibt es nie als `ja`.
Der Satz gilt für den Stichtag 1. Jänner 2027 und alle Eingaben. -/
theorem sbg_absonderung_nie_ja : ∀ (fall : Absonderungsfall) (m v : Wertung), absonderungBewilligt ⟨2027, 1, 1⟩ fall m v ≠ .ja := by
  intro fall m v; cases fall <;> cases m <;> cases v <;> decide

/-- Beispiel: Anteil mit einem anderen Mitglied verbunden (lit a), keine Versagung: die Bewilligung bleibt `offen`, weil das
Ermessen (`kann`) und der Antrag nicht geprüft sind. -/
theorem sbg_absonderung_beispiel : absonderungBewilligt ⟨2027, 1, 1⟩ .mitMitglied .offen .nein = .offen := by decide

/-- Beispiel: Ohne einen der Fälle lit a bis c ist die Absonderung nach Abs 4 nicht möglich. -/
theorem sbg_absonderung_keiner : absonderungBewilligt ⟨2027, 1, 1⟩ .keiner .ja .nein = .nein := by decide

/-- Beispiel: Fremde Liegenschaft (lit c) ohne Mehrheit: nicht möglich, auch ohne Versagung. -/
theorem sbg_absonderung_anFremde_ohne_mehrheit : absonderungBewilligt ⟨2027, 1, 1⟩ .anFremde .nein .nein = .nein := by decide

/-- Beispiel: Ein Versagungsgrund nach § 38 Abs 5 (Wertung `ja`) macht die Bewilligung unmöglich. -/
theorem sbg_absonderung_versagt : absonderungBewilligt ⟨2027, 1, 1⟩ .mitMitglied .offen .ja = .nein := by decide

/-- Beispiel: Der Versagungsgrund lit d (Weiderechte verbunden und nicht übertragen) als Tatsache. -/
theorem sbg_versagung_weiderechte : versagung .nein .nein .nein true true = .ja := by decide

/-- Beispiel: Vor dem 1. November 2026 ist die Veräußerung `ungeklaert`, auch bei 5 000 m². -/
theorem sbg_veraeusserung_vor_fassung : veraeusserung ⟨2010, 1, 1⟩ 5000 .nein .nein = .ungeklaert := by decide

/-- Beispiel: Veräußerung über 10 000 m² bei fehlender Gefährdung und offener Landeskultur: die Genehmigung bleibt `offen`. -/
theorem sbg_veraeusserung_offen : veraeusserung ⟨2027, 3, 1⟩ 20000 .nein .offen = .genehmigungNoetig .offen := by decide

/-- Beispiel: Ein walzender Anteil ohne Versagungsgrund ist bewilligt. -/
theorem sbg_walzend_beispiel : walzendBewilligt ⟨2027, 3, 1⟩ .nein = .ja := by decide

/-- Beispiel: 20 Jahre seit 15. Jänner 2006, am 15. Jänner 2027 erfüllt; alle Voraussetzungen erfüllt: anerkannt. -/
theorem anerkennung_beispiel_ja :
    anerkennung ⟨2006, 1, 15⟩ ⟨2027, 1, 15⟩ .ja .ja .ja .nein true = .ja := by decide

/-- Beispiel: Ausübung seit 15. Jänner 2007; am 14. Jänner 2027 sind die 20 Jahre noch nicht voll: nicht anerkannt. -/
theorem anerkennung_beispiel_nein_frist :
    anerkennung ⟨2007, 1, 15⟩ ⟨2027, 1, 14⟩ .ja .ja .ja .nein true = .nein := by decide

/-- Beispiel: lit b liegt vor, die Anerkennung ist nicht möglich, obwohl die Zeit erfüllt ist. -/
theorem anerkennung_versagung : anerkennung ⟨2006, 1, 15⟩ ⟨2027, 1, 15⟩ .ja .ja .ja .ja true = .nein := by decide

/-- Ein Versagungsgrund nach § 38 Abs 5 lit b oder c schließt die Anerkennung ab 1. November 2026 aus, gleich wie die übrigen
Eingaben lauten (gerechnet für den Stichtag 15. Jänner 2027). -/
theorem anerkennung_versagung_allgemein (beginn : Datum) (n u g : Wertung) (b : Bool) :
    anerkennung beginn ⟨2027, 1, 15⟩ n u g .ja b = .nein := by
  unfold anerkennung
  cases Wertung.ofBool (Datum.le (beginn.plusJahre 20) ⟨2027, 1, 15⟩) <;> cases b <;> cases n <;> cases u <;> cases g <;> decide

/-- Vor dem 1. November 2026 bleibt die Anerkennung `offen`, weil der frühere Wortlaut nicht geprüft ist. -/
theorem anerkennung_vor_fassung :
    anerkennung ⟨2006, 1, 15⟩ ⟨2026, 10, 31⟩ .ja .ja .ja .nein true = .offen := by decide

/-- Beispiel: keine Anerkennung ohne Grundbuch-Ersichtlichkeit, auch bei allen anderen Voraussetzungen. -/
theorem anerkennung_grundbuch : anerkennung ⟨2006, 1, 15⟩ ⟨2027, 1, 15⟩ .ja .ja .ja .nein false = .nein := by decide

/-- Grenze der Teilung: 10 000 m² ohne Anteile und Baulichkeiten sind genehmigungsfrei, 10 001 m² nicht. -/
theorem sbg_teilung_grenze :
    teilungGenehmigungsfrei ⟨2027, 3, 1⟩ 10000 false .nein = .ja ∧
    teilungGenehmigungsfrei ⟨2027, 3, 1⟩ 10001 false .nein = .nein := by decide

/-- Liegen auf der Trennfläche Anteilsrechte, greift die Ausnahme nicht, auch bei 1 m². -/
theorem teilung_anteilsrechte : teilungGenehmigungsfrei ⟨2027, 3, 1⟩ 1 true .nein = .nein := by decide

/-- Mit Baulichkeiten, die für die Mitgliedschaft maßgeblich sind, ist die Teilung genehmigungspflichtig. -/
theorem teilung_baulichkeiten : teilungGenehmigungsfrei ⟨2027, 3, 1⟩ 5000 false .ja = .nein := by decide

/-- Grenze der Veräußerung: genau 10 000 m² brauchen keine Genehmigung, 10 001 m² schon. -/
theorem veraeusserung_grenze :
    veraeusserung ⟨2027, 3, 1⟩ 10000 .nein .nein = .keineGenehmigungNoetig ∧
    veraeusserung ⟨2027, 3, 1⟩ 10001 .nein .nein = .genehmigungNoetig .ja := by decide

/-- Beispiel: Gefährdung des Wirtschaftsbetriebs versagt die Genehmigung. -/
theorem veraeusserung_gefaehrdet : veraeusserung ⟨2027, 3, 1⟩ 20000 .ja .nein = .genehmigungNoetig .nein := by decide

/-- Beschwerde (§ 40 Abs 6): zwei Wochen nach dem Bekanntwerden am 5. Jänner 2027; der 19. Jänner ist der letzte Tag. -/
theorem beschwerde_zwei_wochen :
    beschwerdeRechtzeitig .sonst ⟨2027, 1, 5⟩ ⟨2027, 1, 19⟩ = .ja ∧
    beschwerdeRechtzeitig .sonst ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ = .nein := by decide

/-- Beschwerde mit rechnerischem Ende an einem Samstag (16. Jänner 2027): Nach § 33 Abs 2 AVG ist der Montag (18. Jänner) der
letzte Tag, am Dienstag ist es zu spät. -/
theorem sbg_beschwerde_wochenende :
    beschwerdeRechtzeitig .sonst ⟨2027, 1, 2⟩ ⟨2027, 1, 16⟩ = .ja ∧
    beschwerdeRechtzeitig .sonst ⟨2027, 1, 2⟩ ⟨2027, 1, 18⟩ = .ja ∧
    beschwerdeRechtzeitig .sonst ⟨2027, 1, 2⟩ ⟨2027, 1, 19⟩ = .nein := by decide

/-- Beschluss der Vollversammlung ohne ordnungsgemäße Ladung, gefasst am 5. Jänner 2027: Bis 5. April ist die Beschwerde
jedenfalls rechtzeitig, danach ist es `offen` (Beginn der drei Monate nicht genannt). -/
theorem beschwerde_drei_monate :
    beschwerdeRechtzeitig .vollversammlungNichtGeladen ⟨2027, 1, 5⟩ ⟨2027, 4, 5⟩ = .ja ∧
    beschwerdeRechtzeitig .vollversammlungNichtGeladen ⟨2027, 1, 5⟩ ⟨2027, 4, 6⟩ = .offen := by decide

/-- Ein geladenes Mitglied, das bei der Vollversammlung weder anwesend noch vertreten war, darf nicht beschwerdeführen. -/
theorem beschwerde_befugt_beispiel : beschwerdebefugt .vollversammlungGeladen false true = false := by decide

/-- Unterbrechung nach § 38 Abs 1a: Mitteilung am 1. Februar 2027, das Ende der höchstens einjährigen Frist ist der 1. Februar 2028. -/
theorem unterbrechung_beispiel : unterbrechungEnde ⟨2027, 2, 1⟩ = some (Ende.am (⟨2028, 2, 1⟩ : Datum).toTag) := by decide

/-- Mitteilung binnen vier Wochen nach der Verständigung am 1. Februar 2027: der 1. März ist der letzte Tag. -/
theorem sbg_mitteilung_beispiel :
    mitteilungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ mitteilungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide

/-- § 40 Abs 6 Satz 7: Mitteilung am 5. Jänner 2027, letzter Tag 19. Jänner; ohne Schrift nie, vor der Mitteilung offen. -/
theorem sbg_bescheid_begehren :
    bescheidBegehrenRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 19⟩ true = .ja ∧ bescheidBegehrenRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ true = .nein ∧
      bescheidBegehrenRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ true = .offen ∧ bescheidBegehrenRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ true = .ja ∧
      bescheidBegehrenRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 19⟩ false = .nein := by decide

end AustrianLawLean.SbgFLG.Agrargemeinschaft
