import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Verfahren um den Behindertenpass: Sperrfrist, Anzeige, Reisekosten, Beschwerde (§§ 41, 43, 45, 46 BBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer 10008713:
§ 41 (`NOR40278486`, seit 1. 9. 2026), § 43 (`NOR40263949`, seit 19. 7. 2024), § 45 (`NOR40263950`, seit 19. 7. 2024), § 46
(`NOR40170149`, seit 1. 7. 2015), § 54 (`NOR40278487`, seit 2. 7. 2026). Verwaltungsgerichtsverfahrensgesetz (VwGVG) § 14 (`NOR40235308`).

**Stand von § 41:** § 41 in dieser Fassung gilt seit 1. 9. 2026 (neuer Abs 1a; § 54 Abs 28 BBG: „§ 41 Abs. 1a in der Fassung des
Bundesgesetzes BGBl. I Nr. 45/2026 tritt mit 1. September 2026 in Kraft.“). Abs 2 ist gegenüber der früheren Fassung
(`NOR40163653`) unverändert; die Beispiele mit Tagen vor dem 1. 9. 2026 bleiben davon unberührt.

Zitate:
* **§ 41 Abs 2 BBG:** „Anträge auf Ausstellung eines Behindertenpasses, auf Vornahme von Zusatzeintragungen oder auf Einschätzung
  des Grades der Behinderung sind ohne Durchführung eines Ermittlungsverfahrens zurückzuweisen, wenn seit der letzten
  rechtskräftigen Entscheidung noch kein Jahr vergangen ist. Dies gilt nicht, wenn eine offenkundige Änderung einer
  Funktionsbeeinträchtigung glaubhaft geltend gemacht wird.“
* **§ 43 Abs 2 BBG:** „Der Besitzer des Behindertenpasses ist verpflichtet, dem Bundesamt für Soziales und Behindertenwesen binnen
  vier Wochen jede Änderung anzuzeigen, durch die behördliche Eintragungen im Behindertenpaß berührt werden, und über
  Aufforderung dem Bundesamt für Soziales und Behindertenwesen den Behindertenpaß vorzulegen.“
* **§ 45 Abs 1 BBG:** „Anträge auf Ausstellung eines Behindertenpasses, auf Vornahme einer Zusatzeintragung oder auf Einschätzung
  des Grades der Behinderung sind unter Anschluß der erforderlichen Nachweise bei dem Bundesamt für Soziales und Behindertenwesen
  einzubringen.“
* **§ 45 Abs 6 BBG:** „Reisekosten, die einem behinderten Menschen dadurch erwachsen, dass er im Zusammenhang mit einem Verfahren
  auf Ausstellung eines Behindertenpasses einer Ladung des Sozialministeriumservice Folge leistet, sind in dem im § 49 des
  Kriegsopferversorgungsgesetzes 1957 angeführten Umfang zu ersetzen. Der Ersatz der Reisekosten entfällt, wenn die Fahrtstrecke
  (Straßenkilometer) zwischen dem Wohnort und dem Ort der Untersuchung 50 km (einfache Strecke) nicht übersteigt.“
* **§ 46 BBG:** „Die Beschwerdefrist beträgt abweichend von den Vorschriften des Verwaltungsgerichtsverfahrensgesetzes, BGBl. I
  Nr. 33/2013, sechs Wochen. Die Frist zur Erlassung einer Beschwerdevorentscheidung beträgt zwölf Wochen. In
  Beschwerdeverfahren vor dem Bundesverwaltungsgericht dürfen neue Tatsachen und Beweismittel nicht vorgebracht werden.“
* **§ 14 Abs 1 VwGVG:** „Im Verfahren über Beschwerden gemäß Art. 130 Abs. 1 Z 1 B-VG steht es der Behörde frei, den angefochtenen
  Bescheid innerhalb von zwei Monaten aufzuheben, abzuändern oder die Beschwerde zurückzuweisen oder abzuweisen
  (Beschwerdevorentscheidung). […]“ Die Beschwerdefrist von vier Wochen (§ 7 Abs 4 VwGVG) steht in `VwGVG.Beschwerde`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "BBG §41" --gericht Vwgh` (11 Treffer, alle gelesen), `"BBG §46"` (2 Treffer,
beide gelesen); `ris.py judikatur "Behindertenpass Neuerungsverbot" --gericht Vfgh` (1 Treffer, VfGH G225/2021, gelesen).
* **VwGH Ro 2021/11/0008, 14. 3. 2024 (`ECLI:AT:VWGH:2024:RO2021110008.J01`):** »In §§ 41 Abs. 2 und 45 Abs. 1 BBG 1990 werden
  explizit nur Anträge auf Ausstellung eines Behindertenpasses, auf Vornahme von Zusatzeintragungen sowie auf Einschätzung (und
  damit auch auf Neueinschätzung) des Grades der Behinderung genannt. Weder der Gesetzestext noch die Erläuterungen lassen
  erkennen, dass nach den genannten Bestimmungen andere Anträge an die belangte Behörde zulässig wären. […]« Dazu
  `ECLI:AT:VWGH:2024:RO2021110008.J02`: »[…] Somit hat die Behörde, wenn ihr eine den Inhalt des Behindertenpasses betreffende
  Änderung angezeigt wird, diese von Amts wegen wahrzunehmen.« **Rechtsprechungssatz** `kein_antrag_auf_befristungsaenderung`.
* **VwGH 2008/11/0083, 16. 9. 2008 (`ECLI:AT:VWGH:2008:2008110083.X01`):** »Nicht einmal zwei Monate nach Zustellung dieses Bescheides, hat die Bfin einen neuerlichen Antrag auf Neufestsetzung des Grades ihrer Behinderung eingebracht.« Er war zurückzuweisen; »„Offenkundig“ sind solche Tatsachen, deren Richtigkeit - unter Bedachtnahme auf die
  Lebenserfahrung - der allgemeinen Überzeugung entsprechen bzw. allgemein bekannt sind. […] Denn „Offenkundigkeit“ bringt es mit
  sich, dass eine Tatsache erkennbar ist, ohne dass eine Prüfung der individuellen Situation erforderlich ist.«
  **Rechtsprechungssatz** `pruefung_noetig_nicht_offenkundig`. Anwendung des Sachverhalts: `zwei_monate_nach_zustellung`.
* **VwGH Ra 2023/11/0140, 25. 3. 2025 (`ECLI:AT:VWGH:2025:RA2023110140.L02`):** »Dabei ging der VfGH vor dem Hintergrund der
  Gesetzesmaterialien (AB 564 BlgNR 25. GP, 2) davon aus, dass das in § 46 BBG normierte Verbot, neue Tatsachen oder Beweismittel
  vorzubringen, erst ab der Vorlage der Beschwerde an das BVwG gilt (VfSlg. 20.515/2021). Dieser Auslegung schließt sich der VwGH
  an.« **Rechtsprechungssatz** `neuerungen_in_der_beschwerde`. Die Entscheidung des VfGH, der der VwGH folgt, ist der nächste Punkt.
* **VfGH G225/2021, 14. 12. 2021 (`ECLI:AT:VFGH:2021:G225.2021`, VfSlg. 20.515/2021):** Der VfGH geht »davon aus, dass das Verbot, neue Tatsachen oder Beweismittel vorzubringen, erst ab der Vorlage der Beschwerde an das Bundesverwaltungsgericht (BVwG) gilt«; zum Gutachten des BVwG: »[…] steht es dem Behindertenpasswerber im Rahmen des ihm seitens des BVwG einzuräumenden rechtlichen
  Gehörs in der vom Behindertenpasswerber als zweckmäßig erachteten Art und Weise offen, diesem Gutachten, etwa auch durch
  Beibringung eines Sachverständigengutachtens, entgegenzutreten.« Das Modell folgt dem ersten Teil in `neuerungenZulaessig`; der
  zweite Teil (Erwiderung auf ein vom BVwG eingeholtes Gutachten) ist nicht modelliert.
* **VwGH Ra 2022/11/0204, 5. 9. 2023 (`ECLI:AT:VWGH:2023:RA2022110204.L02`):** Das Neuerungsverbot sei »im Sinne einer
  Strukturierung des Verfahrens und der Verfahrensökonomie« gerechtfertigt; holt das BVwG ein eigenes Gutachten ein, könne der
  Behindertenpasswerber ihm im Parteiengehör entgegentreten. Wie in VfGH G225/2021 nicht weiter modelliert.

## Befunde

* **Die Beschwerdefrist des BBG ist nie kürzer als die allgemeine (`bbg_frist_nie_kuerzer`):** Wer innerhalb der vier Wochen nach
  § 7 Abs 4 VwGVG einbringt, ist bei jedem Feiertagskalender auch nach § 46 BBG rechtzeitig. Als Beispiel (nicht als Allsatz):
  Bei Zustellung am Freitag, 4. Dezember 2026 enden die vier Wochen nach der Verschiebung nach § 33 Abs 2 AVG am Montag,
  4. Jänner 2027, die sechs Wochen am Freitag, 15. Jänner 2027 (`beschwerde_beispiel`).
* **Die Frist für die Beschwerdevorentscheidung ist im BBG immer länger als zwei Monate (`bve_laenger_als_zwei_monate`):** Zwölf
  Wochen sind 84 Tage, zwei Monate höchstens 62 Tage; auch nach der Verschiebung auf einen Werktag endet die Frist des BBG später
  als die des § 14 Abs 1 VwGVG (für Beginn ab dem Jahr 1600).
* **Die Sperrfrist (`sperrfrist_grenze`, Lesart):** Ein Antrag am Jahrestag der letzten rechtskräftigen Entscheidung ist noch
  zurückzuweisen, am Tag danach nicht mehr; vom 29. Februar gerechnet endet das Jahr am 28. Februar. Eine offenkundige Änderung
  öffnet die Sperre nur, wenn sie ohne Prüfung der individuellen Lage erkennbar ist (VwGH 2008/11/0083).
* **Neue Tatsachen in der Beschwerde sind erlaubt, nach der Vorlage nicht (`neuerungen_in_der_beschwerde`, VfGH G225/2021, VwGH
  Ra 2023/11/0140):** Eine Lesart, nach der das Verbot schon mit der Erhebung der Beschwerde beginnt, geht im Abschnitt zwischen
  Erhebung und Vorlage anders aus (`fruehe_lesart_weicht_ab` zeigt, dass sich die beiden Funktionen dort unterscheiden); dass sie
  mit dem Rechtssatz nicht vereinbar ist, liegt in der Definition `neuerungenZulaessig`, die dem Rechtssatz folgt. Auch nach der
  Vorlage darf der Antragsteller auf ein vom BVwG eingeholtes Gutachten noch erwidern, etwa mit einem eigenen Gutachten (VfGH
  G225/2021); das Modell bildet das nicht ab.
* **Reisekosten (`reisekosten_grenze`):** Der Ausschluss des § 45 Abs 6 Satz 2 greift bei 50 Straßenkilometern einfacher Strecke,
  bei 51 nicht. Ob Ersatz zusteht und in welchem Umfang, hängt außerdem von Satz 1 ab (Ladung des Sozialministeriumservice,
  Umfang nach § 49 KOVG 1957); das ist nicht modelliert.

## Nicht modelliert

* § 41 Abs 1 (Nachweise, Einschätzung durch das Bundesamt), Abs 1a (Vertrauensperson), Abs 3 (Einstellung bei Verweigerung der
  Untersuchung), § 45 Abs 1a bis 1c (Lichtbilder), Abs 3 bis 5 (Senat, Laienrichter), der Umfang des Reisekostenersatzes nach § 49
  KOVG 1957 und die Ladung als Voraussetzung des Ersatzes (§ 45 Abs 6 Satz 1).
* Wann eine Entscheidung rechtskräftig wird: Der Tag, ab dem das Jahr läuft, ist eine Eingabe. Ob er der Tag der Erlassung
  (Zustellung) oder der Tag der Rechtskraft der letzten Entscheidung ist, sagt § 41 Abs 2 nicht ausdrücklich („seit der letzten
  rechtskräftigen Entscheidung“); der Rechtssatz zu VwGH 2008/11/0083 nennt die Zustellung nur als Zeitangabe, entschieden hat er
  die Frage nicht (dort lag der Antrag nach jeder Rechnung im Jahr). Die Rechnung des Jahres nach § 32 Abs 2 AVG ist eine
  **Lesart**, § 41 Abs 2 ordnet sie nicht an.
* Beginn der Anzeigefrist nach § 43 Abs 2 (Eintritt der Änderung oder Kenntnis davon: Eingabe) und Folgen einer verspäteten
  Anzeige; Beginn der Frist für die Beschwerdevorentscheidung (Einlangen der Beschwerde: Eingabe, Lesart).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41 Abs 2, 43 Abs 2, 45 Abs 6, 46 BBG, § 14 VwGVG, VwGH 2008/11/0083, Ra 2023/11/0140 | `bbg_frist_nie_kuerzer`, `bve_laenger_als_zwei_monate`, `kein_antrag_auf_befristungsaenderung`, `neuerungen_in_der_beschwerde`

namespace AustrianLawLean.BBG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen fristEndeMonate verschiebe verschiebe_nie_frueher
  maxVerschiebung kalender2026 tagNr frei)

/-! ## Antrag und Sperrfrist (§ 41 Abs 2, § 45 Abs 1) -/

/-- Wofür ein Antrag gestellt wird. -/
inductive Antragsart where
  /-- Ausstellung eines Behindertenpasses. -/
  | ausstellung
  /-- Vornahme einer Zusatzeintragung. -/
  | zusatzeintragung
  /-- Einschätzung (auch Neueinschätzung) des Grades der Behinderung. -/
  | einschaetzung
  /-- Änderung oder Streichung einer eingetragenen Befristung (VwGH Ro 2021/11/0008: kein Antragsrecht). -/
  | befristungAendern
  deriving DecidableEq, Repr

/-- § 41 Abs 2, § 45 Abs 1 und VwGH Ro 2021/11/0008: nur die drei genannten Anträge sind vorgesehen. -/
def antragsrecht : Antragsart → Bool
  | .befristungAendern => false
  | _ => true

/-- § 41 Abs 2 Satz 1: Seit der letzten rechtskräftigen Entscheidung (`entscheidung`: der Tag, ab dem gerechnet wird) ist am Tag
    des Antrags noch kein Jahr vergangen. **Lesart:** Das Jahr endet nach § 32 Abs 2 AVG mit Ablauf des gleichnamigen Tages des
    Folgejahres (`Datum.plusJahre`, Klemmregel am 29. Februar). -/
def innerhalbJahr (entscheidung antrag : Datum) : Bool := Datum.le antrag (Datum.plusJahre entscheidung 1)

/-- **Grenze beidseitig:** Letzte Entscheidung am 10. März 2025: Antrag am 10. März 2026 noch innerhalb des Jahres, am
    11. März 2026 nicht mehr. Vom 29. Februar 2024 gerechnet endet das Jahr am 28. Februar 2025. -/
theorem sperrfrist_grenze :
    innerhalbJahr ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = true ∧ innerhalbJahr ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = false ∧
    innerhalbJahr ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ = true ∧ innerhalbJahr ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ = false := by
  decide

/-- § 41 Abs 2 Satz 2 mit VwGH 2008/11/0083: Eine offenkundige Änderung ist glaubhaft geltend gemacht, wenn sie ohne Prüfung der
    individuellen Situation erkennbar ist (`pruefungNoetig` verneint) und glaubhaft gemacht ist (beides Wertungen). -/
def offenkundigeAenderung (p : Wertung × Wertung) : Wertung := Wertung.und (Wertung.nicht p.1) p.2

/-- **Rechtsprechungssatz (VwGH 2008/11/0083):** Braucht die behauptete Änderung eine Prüfung der individuellen Situation (etwa ein
    Gutachten), ist sie nicht offenkundig, gleich wie glaubhaft sie gemacht wird. Ausgewiesen: Die Rechtsprechung steht in der
    Definition `offenkundigeAenderung`; der Satz hält sie fest. -/
theorem pruefung_noetig_nicht_offenkundig (g : Wertung) : offenkundigeAenderung (.ja, g) = .nein := by
  cases g <;> rfl

/-- Ergebnis der Prüfung eines Antrags. -/
inductive Antragsergebnis where
  /-- Für diesen Antrag gibt es kein Antragsrecht; die Behörde nimmt eine angezeigte Änderung von Amts wegen wahr
      (VwGH Ro 2021/11/0008, J01 und J02). -/
  | keinAntragsrecht
  /-- § 41 Abs 2 Satz 1: ohne Ermittlungsverfahren zurückzuweisen. -/
  | zurueckzuweisen
  /-- Der Antrag ist inhaltlich zu prüfen (Ermittlungsverfahren). -/
  | inhaltlichZuPruefen
  /-- Innerhalb der Sperrfrist, und ob eine offenkundige Änderung glaubhaft gemacht ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ergebnistyp als flacher Typ mit dem Offen-Ausgang `Antragsergebnis.offen`. -/
instance : Verfeinerbar Antragsergebnis := Verfeinerbar.flach Antragsergebnis.offen

/-- Der Ausgang bei festen Tatsachen (`gesperrt`: Antrag innerhalb des Jahres) und den beiden Wertungen. -/
def ausgang (art : Antragsart) (gesperrt : Bool) (p : Wertung × Wertung) : Antragsergebnis :=
  if antragsrecht art = false then .keinAntragsrecht
  else if gesperrt = false then .inhaltlichZuPruefen
  else match offenkundigeAenderung p with
    | .ja => .inhaltlichZuPruefen
    | .nein => .zurueckzuweisen
    | .offen => .offen

/-- § 41 Abs 2: Prüfung eines Antrags am Tag `antrag`; `letzte` ist der Tag der letzten rechtskräftigen Entscheidung (`none`: es
    gibt keine), `pruefungNoetig` und `glaubhaft` die Wertungen zu Satz 2. -/
def pruefeAntrag (art : Antragsart) (letzte : Option Datum) (antrag : Datum) (pruefungNoetig glaubhaft : Wertung) :
    Antragsergebnis :=
  ausgang art (match letzte with | none => false | some e => innerhalbJahr e antrag) (pruefungNoetig, glaubhaft)

/-- **Rechtsprechungssatz (VwGH Ro 2021/11/0008):** Ein Antrag auf Änderung oder Streichung der Befristung ist nie inhaltlich zu
    prüfen, auch nicht nach Ablauf eines Jahres. Ausgewiesen: Die Rechtsprechung steht in der Definition `antragsrecht`; der Satz
    hält sie fest. -/
theorem kein_antrag_auf_befristungsaenderung (letzte : Option Datum) (antrag : Datum) (p g : Wertung) :
    pruefeAntrag .befristungAendern letzte antrag p g = .keinAntragsrecht := by
  simp [pruefeAntrag, ausgang, antragsrecht]

/-- **Beispiel (nach dem Muster von VwGH 2008/11/0083, Anwendung):** Bescheid zugestellt am 2. Juni 2007, neuer Antrag auf
    Neufestsetzung knapp zwei Monate später: Ohne offenkundige Änderung ist zurückzuweisen; ist die behauptete Änderung nur durch Gutachten zu
    klären, ebenso. Ein Jahr und einen Tag später ist inhaltlich zu prüfen. (Die Tage sind erfunden; die Entscheidung nennt nur
    „nicht einmal zwei Monate“.) -/
theorem zwei_monate_nach_zustellung :
    pruefeAntrag .einschaetzung (some ⟨2007, 6, 2⟩) ⟨2007, 7, 30⟩ .offen .nein = .zurueckzuweisen ∧
    pruefeAntrag .einschaetzung (some ⟨2007, 6, 2⟩) ⟨2007, 7, 30⟩ .ja .ja = .zurueckzuweisen ∧
    pruefeAntrag .einschaetzung (some ⟨2007, 6, 2⟩) ⟨2007, 7, 30⟩ .nein .ja = .inhaltlichZuPruefen ∧
    pruefeAntrag .einschaetzung (some ⟨2007, 6, 2⟩) ⟨2007, 7, 30⟩ .nein .offen = .offen ∧
    pruefeAntrag .einschaetzung (some ⟨2007, 6, 2⟩) ⟨2008, 6, 3⟩ .offen .offen = .inhaltlichZuPruefen ∧
    pruefeAntrag .ausstellung none ⟨2007, 7, 30⟩ .offen .offen = .inhaltlichZuPruefen := by
  decide

/-- **Satz (Schnittstelle, `ausgang`):** Bei festen Tatsachen ist die Prüfung monoton und exakt im Paar der Wertungen. -/
theorem ausgang_monoton_exakt (art : Antragsart) (gesperrt : Bool) :
    Monoton (ausgang art gesperrt) ∧ Exakt (ausgang art gesperrt) := by
  have hW : ∀ w : Wertung, Verfeinerbar.Verfeinert w w := Wertung.verfeinert_refl
  by_cases h1 : antragsrecht art = false
  · refine ⟨fun _ _ _ => Or.inr (by simp [ausgang, h1]), fun p ho => ?_⟩
    exact absurd (by simp [ausgang, h1] : ausgang art gesperrt p ≠ Antragsergebnis.offen) ho
  · by_cases h2 : gesperrt = false
    · refine ⟨fun _ _ _ => Or.inr (by simp [ausgang, h1, h2]), fun p ho => ?_⟩
      exact absurd (by simp [ausgang, h1, h2] : ausgang art gesperrt p ≠ Antragsergebnis.offen) ho
    · have hm : Monoton offenkundigeAenderung := by
        rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
        exact Wertung.und_mono (Wertung.nicht_mono ha) hb
      have he : Exakt offenkundigeAenderung :=
        Exakt.prod_und (f := fun w : Wertung => Wertung.nicht w) (g := fun w : Wertung => w) hW hW
          (Exakt.nicht exakt_wertung) exakt_wertung
      exact flach_monoton_exakt Antragsergebnis.offen offenkundigeAenderung (fun _ => .inhaltlichZuPruefen)
        (fun _ => .zurueckzuweisen) (fun p => by simp only [ausgang, h1, h2]; rfl) hm he
        (fun _ _ _ => rfl) (fun _ _ _ => rfl) (fun _ => by decide) (fun _ => by decide) (fun _ _ => by decide)

/-! ## Anzeigepflicht (§ 43 Abs 2) -/

/-- § 43 Abs 2: Ende der Frist von vier Wochen für die Anzeige einer Änderung, die am Tag `aenderung` eintritt. **Lesart:** Die
    Frist beginnt mit dem Eintritt der Änderung und wird nach §§ 32, 33 AVG gerechnet. -/
def anzeigefristEnde (k : Kalender) (aenderung : Tag) : Tag := fristEndeWochen k aenderung 4

/-- Beispiel: Änderung am Freitag, 4. Dezember 2026: Die vier Wochen enden am Freitag, 1. Jänner 2027 (Neujahr), also am Montag,
    4. Jänner 2027. -/
theorem anzeige_beispiel : anzeigefristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 := by decide

/-! ## Reisekosten (§ 45 Abs 6) -/

/-- § 45 Abs 6 Satz 2: „Der Ersatz der Reisekosten entfällt, wenn die Fahrtstrecke (Straßenkilometer) zwischen dem Wohnort und dem Ort
    der Untersuchung 50 km (einfache Strecke) nicht übersteigt.“ `true` heißt nur: Dieser Ausschlussgrund greift nicht. Satz 1 verlangt
    außerdem, dass dem behinderten Menschen die Reisekosten dadurch erwachsen, dass er im Zusammenhang mit einem Verfahren auf
    Ausstellung eines Behindertenpasses einer Ladung des Sozialministeriumservice Folge leistet, und ersetzt sie „in dem im § 49 des
    Kriegsopferversorgungsgesetzes 1957 angeführten Umfang“; beides ist nicht modelliert. Kilometer als ganze Zahl (Modellentscheidung,
    der Wortlaut nennt keine Rundung). -/
def reisekostenersatz (km : Nat) : Bool := decide (50 < km)

/-- **Grenze beidseitig:** Bei 50 km greift der Ausschluss, bei 51 km nicht. -/
theorem reisekosten_grenze : reisekostenersatz 50 = false ∧ reisekostenersatz 51 = true := by decide

/-! ## Beschwerde (§ 46) -/

/-- § 46 Satz 1: Ende der Beschwerdefrist von sechs Wochen ab dem Tag `beginn` (Zustellung), §§ 32, 33 AVG über § 17 VwGVG. -/
def beschwerdefristEnde (k : Kalender) (beginn : Tag) : Tag := fristEndeWochen k beginn 6

/-- Beispiel ohne Verschiebung: Änderung am Montag, 2. März 2026: Die vier Wochen der Anzeigefrist enden am Montag, 30. März 2026,
    einem Werktag; die sechs Wochen der Beschwerdefrist bei Zustellung am selben Tag enden am Montag, 13. April 2026, ebenfalls
    ohne Verschiebung. -/
theorem anzeige_ohne_verschiebung :
    anzeigefristEnde kalender2026 (tagNr 2026 3 2) = tagNr 2026 3 30 ∧
    beschwerdefristEnde kalender2026 (tagNr 2026 3 2) = tagNr 2026 4 13 := by decide

/-- § 46 Satz 2: Ende der Frist für die Beschwerdevorentscheidung, zwölf Wochen ab dem Tag `einlangen` (Lesart: Einlangen der
    Beschwerde bei der Behörde). -/
def bveFristEnde (k : Kalender) (einlangen : Tag) : Tag := fristEndeWochen k einlangen 12

/-- Hilfssatz: § 33 Abs 2 AVG verschiebt höchstens um so viele Tage, wie die Schranke erlaubt. -/
theorem verschiebe_hoechstens (k : Kalender) : ∀ (n t : Nat), @LE.le Nat _ (verschiebe k n t) (t + n) := by
  intro n
  induction n with
  | zero => intro t; simp [verschiebe]
  | succ n ih =>
    intro t
    by_cases h : frei k t = true
    · have := ih (t + 1)
      simp only [verschiebe, h, ite_true]
      omega
    · simp [verschiebe, h]

/-- **Satz (nie kürzer):** Für jeden Feiertagskalender und jeden Tag der Zustellung endet die Frist des § 46 BBG nicht vor der
    Beschwerdefrist des § 7 Abs 4 VwGVG gegen einen Bescheid; wer nach dem VwGVG rechtzeitig wäre, ist es auch nach dem BBG. -/
theorem bbg_frist_nie_kuerzer (k : Kalender) (b e : Tag)
    (h : e ≤ VwGVG.Beschwerde.beschwerdefristEnde k .bescheid b) : e ≤ beschwerdefristEnde k b := by
  have h1 := verschiebe_hoechstens k maxVerschiebung (b + 7 * 4)
  have h2 := verschiebe_nie_frueher k maxVerschiebung (b + 7 * 6)
  simp only [VwGVG.Beschwerde.beschwerdefristEnde, VwGVG.Beschwerde.beschwerdefristWochen, fristEndeWochen] at h
  simp only [beschwerdefristEnde, fristEndeWochen]
  have h' : @LE.le Nat _ e (verschiebe k maxVerschiebung (b + 7 * 4)) := h
  show @LE.le Nat _ e (verschiebe k maxVerschiebung (b + 7 * 6))
  have hmax : maxVerschiebung = 14 := rfl
  omega

/-- **Beispiel:** Bescheid zugestellt am Freitag, 4. Dezember 2026: Die vier Wochen des VwGVG enden am Montag, 4. Jänner 2027
    (Neujahr verschoben), die sechs Wochen des BBG am Freitag, 15. Jänner 2027. Eine Beschwerde am 15. Jänner ist nach dem BBG
    rechtzeitig, am 18. Jänner nicht mehr. -/
theorem beschwerde_beispiel :
    VwGVG.Beschwerde.beschwerdefristEnde kalender2026 .bescheid (tagNr 2026 12 4) = tagNr 2027 1 4 ∧
    beschwerdefristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 15 ∧
    tagNr 2027 1 15 ≤ beschwerdefristEnde kalender2026 (tagNr 2026 12 4) ∧
    ¬ tagNr 2027 1 18 ≤ beschwerdefristEnde kalender2026 (tagNr 2026 12 4) := by
  decide

/-- **Satz (länger als zwei Monate):** Für jeden gültigen Tag des Einlangens ab dem Jahr 1600 und jeden Feiertagskalender endet die
    Frist des § 46 Satz 2 BBG (zwölf Wochen) später als die Frist von zwei Monaten nach § 14 Abs 1 VwGVG, beide nach § 33 Abs 2 AVG
    verschoben. -/
theorem bve_laenger_als_zwei_monate (k : Kalender) (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    fristEndeMonate k d 2 < bveFristEnde k (Datum.toTag d) := by
  have hm := (Datum.monate_laenge d 2 hd h1600).2
  have h1 := verschiebe_hoechstens k maxVerschiebung (Datum.toTag (Datum.plusMonate d 2))
  have h2 := verschiebe_nie_frueher k maxVerschiebung (Datum.toTag d + 7 * 12)
  simp only [fristEndeMonate, bveFristEnde, fristEndeWochen]
  have hmax : maxVerschiebung = 14 := rfl
  simp only [Datum.monateObergrenze, Datum.monateObergrenzeRest] at hm
  show @LT.lt Nat _ (verschiebe k maxVerschiebung (Datum.toTag (Datum.plusMonate d 2)))
    (verschiebe k maxVerschiebung (Datum.toTag d + 7 * 12))
  omega

/-- Beispiel zu `bve_laenger_als_zwei_monate`: Beschwerde eingelangt am 4. Dezember 2026: zwei Monate enden am Donnerstag,
    4. Februar 2027, zwölf Wochen am Freitag, 26. Februar 2027. -/
example : fristEndeMonate kalender2026 ⟨2026, 12, 4⟩ 2 = tagNr 2027 2 4 ∧
    bveFristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 2 26 := by
  decide

/-- Abschnitt des Verfahrens, in dem etwas vorgebracht wird. -/
inductive Abschnitt where
  /-- Verfahren vor dem Bundesamt bis zur Erhebung der Beschwerde. -/
  | verwaltungsverfahren
  /-- Beschwerde erhoben, noch nicht dem Bundesverwaltungsgericht vorgelegt (einschließlich Beschwerdevorentscheidung). -/
  | beschwerdeVorVorlage
  /-- Nach Vorlage der Beschwerde an das Bundesverwaltungsgericht. -/
  | nachVorlage
  deriving DecidableEq, Repr

/-- § 46 Satz 3 in der Auslegung von VfGH (G225/2021, VfSlg. 20.515/2021) und VwGH Ra 2023/11/0140: neue Tatsachen und Beweismittel sind
    erst ab der Vorlage der Beschwerde an das Bundesverwaltungsgericht ausgeschlossen. **Einschränkung (VfGH G225/2021):** Auch nach der
    Vorlage kann der Antragsteller auf ein vom Bundesverwaltungsgericht eingeholtes Sachverständigengutachten im Parteiengehör noch
    erwidern, etwa mit einem eigenen Gutachten; das Verbot soll nur verhindern, dass er etwas vorbringt, „das nicht bereits Gegenstand
    des verwaltungsbehördlichen Verfahrens war“. Das Modell unterscheidet diese Erwiderung nicht; `.nachVorlage = false` ist das Verbot für
    Neuerungen im Übrigen. -/
def neuerungenZulaessig : Abschnitt → Bool
  | .nachVorlage => false
  | _ => true

/-- Zum Vergleich eine Lesart des Wortlauts, nach der das Beschwerdeverfahren schon mit der Erhebung der Beschwerde beginnt.
    Sie ist nicht die Lesart des Modells. -/
def neuerungenZulaessigFrueheLesart : Abschnitt → Bool
  | .verwaltungsverfahren => true
  | _ => false

/-- **Rechtsprechungssatz (VwGH Ra 2023/11/0140):** In der Beschwerde selbst und bis zur Vorlage dürfen neue Tatsachen und
    Beweismittel vorgebracht werden, danach nicht mehr. Ausgewiesen: Die Rechtsprechung steht in der Definition
    `neuerungenZulaessig`; der Satz hält sie fest. -/
theorem neuerungen_in_der_beschwerde :
    neuerungenZulaessig .verwaltungsverfahren = true ∧ neuerungenZulaessig .beschwerdeVorVorlage = true ∧
    neuerungenZulaessig .nachVorlage = false := by
  decide

/-- **Satz:** Ausgewiesen (folgt aus den Definitionen). Die frühe Lesart weicht genau im Abschnitt zwischen Erhebung und Vorlage ab; der
    Satz zeigt nur, dass sich die beiden Funktionen dort unterscheiden. Dass die frühe Lesart mit dem Rechtssatz nicht vereinbar ist,
    liegt in der Definition `neuerungenZulaessig`, die dem Rechtssatz folgt. -/
theorem fruehe_lesart_weicht_ab (a : Abschnitt) :
    neuerungenZulaessig a ≠ neuerungenZulaessigFrueheLesart a ↔ a = .beschwerdeVorVorlage := by
  cases a <;> decide

end AustrianLawLean.BBG.Verfahren
