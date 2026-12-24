import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.AbnahmeStueckgueterHaftungVerfrachter

/-!
# Seehandel: Höhe des Ersatzes für Güter, Höchstbetrag und Umrechnung (§§ 658 bis 661 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 658 (`NOR12022193`), § 659 (`NOR12022194`), § 660 (`NOR12022195`), § 661 (`NOR12022196`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an die Haftung des Verfrachters (§§ 606 bis 609). Laut RIS in Kraft: §§ 658, 659, 661 seit 1. 1. 1940, § 660 seit 15. 4. 1981 (eine frühere Fassung des § 660 ist im RIS nicht gespeichert). **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (Paket 10; RIS-Anmerkung zu § 662). Modelliert ist: der Bezugsort und die Bezugszeit des Wertersatzes (§ 658), die Höhe bei Verlust und Beschädigung mit den Abzügen (§§ 658, 659), der Höchstbetrag je Packung oder Einheit samt Ausnahme und Umrechnung in Euro (§ 660), Ort und Zeit des Kurswerts (§ 661). Die Haftung selbst ist nicht neu gerechnet: ob sie besteht, ist die Antwort zu §§ 606 bis 609 (Modul zur Haftung des Verfrachters); ohne feststehende Haftung wird keine Zahl ausgegeben.

**Umrechnung (§ 660).** Der RIS-Text nennt den Höchstbetrag in Schilling; § 906 UGB (im RIS vom 24. 12. 2026) enthält dafür keine Anpassung. Nach Art. 14 der Verordnung (EG) Nr. 974/98 sind Bezugnahmen auf nationale Währungseinheiten in Rechtsinstrumenten, die am Ende der Übergangszeit bestehen, ‚als Bezugnahme auf die Euro-Einheit entsprechend dem jeweiligen Umrechnungskurs‘ zu verstehen (Art. 14 bis 16 gelten ab Ende der Übergangszeit, 31. 12. 2001 laut Art. 1); Kurs 13,7603 Schilling je Euro (Verordnung (EG) Nr. 2866/98), Rundung auf den nächstliegenden Cent, in der Mitte aufwärts (Art. 5 der Verordnung (EG) Nr. 1103/97; Art. 4 Abs 2: Kurs nicht runden). 10 000 S sind daher 726,73 Euro. Gerechnet wird der Euro-Betrag erst ab dem 1. 1. 2002; davor keine Antwort in Euro.

Gerechnet ist nur der UGB-Text; der Inhalt der Hamburger Regeln ist nicht modelliert.

Zitate:
* **§ 658 UGB:**
  * § 658 Abs 1: „Ist in den Fällen der §§ 606, 607 für gänzlichen oder teilweisen Verlust von Gütern Ersatz zu leisten, so hat der Verfrachter den gemeinen Handelswert oder den gemeinen Wert zu ersetzen, den Güter derselben Art und Beschaffenheit am Bestimmungsort der Güter bei Beginn der Löschung des Schiffes oder, wenn das Schiff an diesem Ort nicht entlöscht wird, bei seiner Ankunft daselbst haben; hiervon kommt in Abzug, was infolge des Verlustes an Zöllen und sonstigen Kosten sowie an Fracht erspart ist.“
  * § 658 Abs 2: „Wird der Bestimmungsort der Güter nicht erreicht, so tritt an dessen Stelle der Ort, wo die Reise endet, oder, wenn die Reise durch Verlust des Schiffes endet, der Ort, wohin die Ladung in Sicherheit gebracht ist.“
* **§ 659 UGB:**
  * § 659: „Ist in den Fällen der §§ 606, 607 für Beschädigung von Gütern Ersatz zu leisten, so hat der Verfrachter den Unterschied zwischen dem Verkaufswert der Güter im beschädigten Zustand und dem gemeinen Handelswert oder dem gemeinen Wert zu ersetzen, den die Güter ohne die Beschädigung am Bestimmungsort zur Zeit der Löschung des Schiffes gehabt haben würden; hiervon kommt in Abzug, was infolge der Beschädigung an Zöllen und sonstigen Kosten erspart ist.“
* **§ 660 UGB:**
  * § 660: „In jedem Fall haftet der Verfrachter für jede Packung oder Einheit bis zu einem Höchstbetrag von 10 000 S, wenn nicht der Ablader die Art und den Wert des Gutes vor dem Beginn der Einladung angegeben hat und diese Angabe in das Konnossement aufgenommen worden ist.“
* **§ 661 UGB:**
  * § 661 Satz 1: „§ 244 des Bürgerlichen Gesetzbuchs findet Anwendung; jedoch erfolgt die Umrechnung nach dem Kurswert, der zur Zeit der Ankunft des Schiffes am Bestimmungsort maßgebend ist.“
  * § 661 Satz 2: „§ 658 Abs. 2 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: je Paragraph ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze, bis 100 Treffer) für §§ 658 bis 661 (je 0 Treffer). Daneben die Wörter Haverei, Konnossement, Überfahrt, Überfahrtsgeld, Schiffsreise, Kreuzfahrt und Verfrachter in Rechtssätzen und Entscheidungstexten (Justiz und VwGH). Der VfGH wurde nicht abgefragt. Im Volltext der Entscheidungen:

* § 660: OGH 7Ob212/10t (29. 6. 2011): Die Vorinstanzen sprachen für den Verlust des Transportguts nach § 660 UGB 726,73 EUR zu (»10.000 ATS = 726,73 EUR«) und wiesen das Mehrbegehren ab; die Revision blieb erfolglos, entschieden hat der OGH nur über die Anwendbarkeit der Hamburger Regeln, nicht über § 660. Die Umrechnung des Modells entspricht dem Betrag.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* §§ 658 und 659 sagen ‚den gemeinen Handelswert oder den gemeinen Wert‘ und nicht, welcher gilt, wenn beide ermittelt sind und auseinandergehen; das Modell gibt dann die Spanne beider Beträge.
* § 658 Abs 2 ersetzt nur den Ort. Die Zeit des Abs 1 (Beginn der Löschung, sonst Ankunft) bleibt am neuen Ort: Ort und Zeit werden daher getrennt gerechnet, `ort658` und `zeit658`; endet die Reise durch Verlust des Schiffes, gibt es weder Löschung noch Ankunft, die Zeit ist dann offen.
* § 658 Abs 1 zieht neben ‚Zöllen und sonstigen Kosten‘ auch die ersparte ‚Fracht‘ ab, § 659 nennt nur ‚Zöllen und sonstigen Kosten‘. Das Modell zieht daher bei Beschädigung keine Fracht ab.
* § 659 nennt als Zeit und Ort den Bestimmungsort zur Zeit der Löschung; ob § 658 Abs 2 bei nicht erreichtem Bestimmungsort auch für die Beschädigung gilt, sagt der Text nicht. `bezug658` ist für § 658 gerechnet.
* Die Abzüge gehen nicht unter null; was bei höheren Ersparnissen als Ersatzwert gilt, sagt der Text nicht anders.
* § 661 Satz 1 verweist auf § 244 des (deutschen) Bürgerlichen Gesetzbuchs, der in Österreich nicht gilt. Was diese Verweisung heute trägt, ist nicht gerechnet; gerechnet sind nur Ort und Zeit des Kurswerts.
* § 660 ‚in jedem Fall‘: das Modell wendet den Höchstbetrag auf den Ersatz je Packung oder Einheit an, ohne Ausnahme für grobes Verschulden (die sagt der Text nicht).

## Befunde

* **Befund:** Endet die Reise anderswo und wird dort entlöscht, zählt der Wert bei Beginn der Löschung an diesem Ort, sonst bei der Ankunft (`bezug_658_beispiele`).
* **Befund:** Der Höchstbetrag je Packung oder Einheit fällt nur weg, wenn Art und Wert vor der Einladung angegeben und ins Konnossement aufgenommen sind (`deckel_660_gdw`).

## Nicht modelliert

* Der Verweis auf § 244 des deutschen Bürgerlichen Gesetzbuchs in § 661 Satz 1 und die Umrechnung selbst (Betrag mal Kurs); der Satz ist nur für Ort und Zeit des Kurswerts gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 658 bis 661 UGB (Seehandel: Höhe des Ersatzes, Höchstbetrag 10 000 S je Einheit in Euro, Kurswert) | `ersatz_verlust_wert`, `ersatz_beschaedigung_wert`, `deckel_660_gdw`, `umrechnung_660`

namespace AustrianLawLean.UGB.ErsatzHoeheHoechstbetrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 658: Bezugsort und Bezugszeit -/

/-- Ort, dessen Werte maßgebend sind. -/
inductive Ort658 where
  /-- Der Bestimmungsort der Güter. -/
  | bestimmungsort
  /-- Der Ort, wo die Reise endet. -/
  | reiseende
  /-- Der Ort, wohin die Ladung in Sicherheit gebracht ist. -/
  | ortDerSicherheit
  deriving DecidableEq, Repr

/-- Zeitpunkt, dessen Werte maßgebend sind. -/
inductive Zeit658 where
  /-- Beginn der Löschung des Schiffes. -/
  | beginnLoeschung
  /-- Ankunft des Schiffes an diesem Ort. -/
  | ankunft
  /-- Der Text ergibt keine Zeit. -/
  | offen
  deriving DecidableEq, Repr

/-- Ob und wie die Reise den Bestimmungsort erreicht. -/
inductive Reiseverlauf658 where
  /-- Der Bestimmungsort wird erreicht. -/
  | bestimmungsortErreicht
  /-- Der Bestimmungsort wird nicht erreicht, die Reise endet anders. -/
  | nichtErreicht
  /-- Die Reise endet durch Verlust des Schiffes. -/
  | schiffsverlust
  deriving DecidableEq, Repr

/-- § 658 Abs 1 und 2: der maßgebende Ort. Bei nicht erreichtem Bestimmungsort tritt der Ort des Reiseendes, beim Verlust des Schiffes der Ort der Sicherheit an seine Stelle.

@key p658/abs2 -/
def ort658 (r : Reiseverlauf658) : Ort658 :=
  match r with
  | .bestimmungsortErreicht => .bestimmungsort
  | .nichtErreicht => .reiseende
  | .schiffsverlust => .ortDerSicherheit

/-- § 658 Abs 1: die maßgebende Zeit, auch am Ort nach Abs 2: der Beginn der Löschung, wird an diesem Ort nicht entlöscht, die Ankunft; beim Verlust des Schiffes ergibt der Text keine Zeit. `entloescht` sagt, ob das Schiff am maßgebenden Ort entlöscht wird.

@key p658/abs1 -/
def zeit658 (r : Reiseverlauf658) (entloescht : Wertung) : Zeit658 :=
  match r with
  | .schiffsverlust => .offen
  | _ =>
    match entloescht with
    | .ja => .beginnLoeschung
    | .nein => .ankunft
    | .offen => .offen

/-- § 658 Abs 1 und 2 (Ort und Zeit zusammen). -/
def bezug658 (r : Reiseverlauf658) (entloescht : Wertung) : Ort658 × Zeit658 :=
  (ort658 r, zeit658 r entloescht)

/-- **Befund (§ 658 Abs 1, 2):** die vier Lagen (erreicht oder nicht, entlöscht oder nicht) und der Schiffsverlust. -/
theorem bezug_658_beispiele :
    bezug658 .bestimmungsortErreicht .ja = (.bestimmungsort, .beginnLoeschung) ∧
      bezug658 .bestimmungsortErreicht .nein = (.bestimmungsort, .ankunft) ∧
      bezug658 .nichtErreicht .ja = (.reiseende, .beginnLoeschung) ∧
      bezug658 .nichtErreicht .nein = (.reiseende, .ankunft) ∧
      bezug658 .nichtErreicht .offen = (.reiseende, .offen) ∧
      bezug658 .schiffsverlust .ja = (.ortDerSicherheit, .offen) := by decide

/-! ## §§ 658 und 659: Höhe des Ersatzes -/

/-- Die ermittelten Werte am Bezugsort und zur Bezugszeit in Cent. Unbekannt ist `none`. -/
structure Werte where
  /-- Der gemeine Handelswert. -/
  handelswert : Option Nat
  /-- Der gemeine Wert. -/
  gemeinerWert : Option Nat
  deriving DecidableEq, Repr

/-- Die maßgebenden Werte als Spanne: beide, wenn nur einer bekannt ist, derselbe; bei zweien der kleinere und der größere; ohne beide keine Spanne. -/
def wertSpanne (w : Werte) : Option (Nat × Nat) :=
  match w.handelswert, w.gemeinerWert with
  | some a, some b => some (min a b, max a b)
  | some a, none => some (a, a)
  | none, some b => some (b, b)
  | none, none => none

/-- § 658 Abs 1: Ersatz bei gänzlichem oder teilweisem Verlust in Cent: der Wert, den Güter derselben Art und Beschaffenheit haben (Eingabe), weniger die ersparten Zölle, sonstigen Kosten und Fracht, nicht unter null; nur bei feststehender Haftung nach §§ 606, 607.

@key p658/abs1 -/
def ersatzVerlustCent (haftung : Wertung) (w : Werte) (ersparteZoelleKosten ersparteFracht : Nat) : Option (Nat × Nat) :=
  match haftung, wertSpanne w with
  | .ja, some (u, o) => some (u - (ersparteZoelleKosten + ersparteFracht), o - (ersparteZoelleKosten + ersparteFracht))
  | _, _ => none

/-- § 659: Ersatz bei Beschädigung in Cent: der Unterschied zwischen dem Wert ohne Beschädigung und dem Verkaufswert im beschädigten Zustand, weniger die ersparten Zölle und sonstigen Kosten (nicht die Fracht), nicht unter null.

@key p659/t1 -/
def ersatzBeschaedigungCent (haftung : Wertung) (wOhne : Werte) (verkaufswertBeschaedigtCent : Option Nat)
    (ersparteZoelleKosten : Nat) : Option (Nat × Nat) :=
  match haftung, wertSpanne wOhne, verkaufswertBeschaedigtCent with
  | .ja, some (u, o), some v => some ((u - v) - ersparteZoelleKosten, (o - v) - ersparteZoelleKosten)
  | _, _, _ => none

/-- **Befund (§ 658):** Mit einem bekannten Wert ist der Ersatz der Wert weniger alle Ersparnisse, nie mehr als der Wert. -/
theorem ersatz_verlust_wert (x z f a : Nat) :
    ersatzVerlustCent .ja ⟨some x, none⟩ z f = some (x - (z + f), x - (z + f)) ∧ x - (z + f) ≤ x ∧
      ersatzVerlustCent .nein ⟨some x, none⟩ z f = none ∧ ersatzVerlustCent .offen ⟨some x, none⟩ z f = none ∧
      ersatzVerlustCent .ja ⟨some x, some a⟩ z f = some (min x a - (z + f), max x a - (z + f)) := by
  refine ⟨rfl, Nat.sub_le _ _, rfl, rfl, rfl⟩

/-- **Befund (§ 659):** Der Ersatz ist die Wertminderung weniger die ersparten Zölle und Kosten; ohne Verkaufswert oder ohne Haftung keine Zahl. -/
theorem ersatz_beschaedigung_wert (x v z : Nat) :
    ersatzBeschaedigungCent .ja ⟨some x, none⟩ (some v) z = some ((x - v) - z, (x - v) - z) ∧ (x - v) - z ≤ x ∧
      ersatzBeschaedigungCent .ja ⟨some x, none⟩ none z = none ∧ ersatzBeschaedigungCent .nein ⟨some x, none⟩ (some v) z = none := by
  refine ⟨rfl, ?_, rfl, rfl⟩
  omega

/-- Ist nur der gemeine Wert bekannt, gilt er. -/
theorem nur_gemeiner_wert : wertSpanne ⟨none, some 5⟩ = some (5, 5) := by decide

/-- Beispiel: Wert 1 000, ersparte Kosten 100, ersparte Fracht 50: Verlust 850; beschädigt mit Verkaufswert 400: 500 (die Fracht zählt hier nicht).
Untergrenze null. -/
theorem ersatz_658_beispiele :
    ersatzVerlustCent .ja ⟨some 100000, none⟩ 10000 5000 = some (85000, 85000) ∧
      ersatzBeschaedigungCent .ja ⟨some 100000, some 90000⟩ (some 40000) 10000 = some (40000, 50000) ∧
      ersatzVerlustCent .ja ⟨some 1000, none⟩ 2000 0 = some (0, 0) ∧
      ersatzVerlustCent .ja ⟨none, none⟩ 0 0 = none := by decide

/-- **Befund (§§ 658 und 659):** Bei gleichen Werten und Ersparnissen, völliger Entwertung (Verkaufswert null) und ersparter Fracht ist der Verlustersatz um die Fracht niedriger als der Beschädigungsersatz. -/
theorem fracht_nur_bei_verlust :
    ersatzVerlustCent .ja ⟨some 1000, none⟩ 100 200 = some (700, 700) ∧
      ersatzBeschaedigungCent .ja ⟨some 1000, none⟩ (some 0) 100 = some (900, 900) := by decide

/-! ## § 660: Höchstbetrag je Packung oder Einheit -/

/-- Umrechnung eines Schillingbetrags (in Groschen) in Cent zum festen Kurs 13,7603 Schilling je Euro, kaufmännisch auf den nächsten Cent (Art. 4 Abs 2 und Art. 5 der Verordnung (EG) Nr. 1103/97). -/
def centAusGroschen (groschen : Nat) : Nat := (groschen * 20000 + 137603) / 275206

/-- **Befund (§ 660):** 10 000 Schilling sind 726,73 Euro; ein halber Cent wird aufwärts gerundet (Grenzwert). -/
theorem umrechnung_660 : centAusGroschen 1000000 = 72673 ∧ centAusGroschen 137603 = 10000 ∧ centAusGroschen 0 = 0 := by decide

/-- **Befund (§ 660):** Rundungsgrenzen der Umrechnung: 1 837 Groschen sind knapp unter einem halben Cent über 133 Cent (133), 135 766 Groschen knapp darüber (9 867). -/
theorem umrechnung_660_grenzen : centAusGroschen 1837 = 133 ∧ centAusGroschen 135766 = 9867 := by decide

/-- § 660: Der Höchstbetrag je Packung oder Einheit in Cent ab dem 1. 1. 2002; davor lautet er auf Schilling, und in Euro wird nichts gerechnet. `tag` ist der Tag, für den der Betrag in Euro ausgedrückt wird; § 660 sagt nicht, ob das der Tag des Schadens, der Zahlung oder des Urteils ist, und das Modell wählt ihn nicht. -/
def hoechstbetragCent (tag : Datum) : Option Nat :=
  if Datum.le ⟨2002, 1, 1⟩ tag then some (centAusGroschen 1000000) else none

/-- Die Angaben, die den Höchstbetrag wegfallen lassen. -/
structure Angabe660 where
  /-- Der Ablader hat die Art des Gutes angegeben. -/
  art : Wertung
  /-- Der Ablader hat den Wert des Gutes angegeben. -/
  wert : Wertung
  /-- Die Angabe erfolgte vor dem Beginn der Einladung. -/
  vorEinladung : Wertung
  /-- Die Angabe ist in das Konnossement aufgenommen. -/
  imKonnossement : Wertung
  deriving DecidableEq, Repr

/-- § 660: Fällt der Höchstbetrag weg? Nur wenn Art **und** Wert vor dem Beginn der Einladung angegeben **und** die Angabe in das Konnossement aufgenommen ist. -/
def ausnahme660 (a : Angabe660) : Wertung :=
  Wertung.und a.art (Wertung.und a.wert (Wertung.und a.vorEinladung a.imKonnossement))

/-- § 660: Der Ersatz je Packung oder Einheit in Cent, als Spanne: mit Ausnahme der Schaden, ohne sie höchstens der Höchstbetrag, bei offener Ausnahme zwischen beiden. Ohne Höchstbetrag in Euro (vor 2002) keine Zahl. `tag` wie bei `hoechstbetragCent` (Tag, für den der Euro-Betrag gerechnet wird; der Text sagt ihn nicht).

@key p660/t1 -/
def ersatzJeEinheitCent (tag : Datum) (a : Angabe660) (schadenCent : Nat) : Option (Nat × Nat) :=
  match hoechstbetragCent tag, ausnahme660 a with
  | some _, .ja => some (schadenCent, schadenCent)
  | some h, .nein => some (min schadenCent h, min schadenCent h)
  | some h, .offen => some (min schadenCent h, schadenCent)
  | none, _ => none

/-- **Befund (§ 660):** Die Ausnahme besteht genau, wenn Art, Wert, Zeit und Aufnahme feststehen; fehlt eine Voraussetzung, ist sie ausgeschlossen. -/
theorem deckel_660_gdw (a b c d : Wertung) :
    (ausnahme660 ⟨a, b, c, d⟩ = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja ∧ d = .ja) ∧
      (ausnahme660 ⟨a, b, c, d⟩ = .nein ↔ a = .nein ∨ b = .nein ∨ c = .nein ∨ d = .nein) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- **Befund (§ 660):** Kein Ergebnis liegt über dem Schaden. -/
theorem deckel_nie_ueber_schaden (t : Datum) (a : Angabe660) (s u o : Nat) (h : ersatzJeEinheitCent t a s = some (u, o)) :
    u ≤ s ∧ o ≤ s := by
  unfold ersatzJeEinheitCent at h
  split at h <;> simp_all <;> omega

/-- Beispiele an den Grenzen: Schaden 726,73 Euro bleibt ganz, 726,74 Euro wird gedeckelt; mit Art und Wert im Konnossement nicht; am 31. 12. 2001 keine Euro-Zahl, am 1. 1. 2002 schon. -/
theorem deckel_660_beispiele :
    ersatzJeEinheitCent ⟨2026, 12, 24⟩ ⟨.nein, .nein, .nein, .nein⟩ 72673 = some (72673, 72673) ∧
      ersatzJeEinheitCent ⟨2026, 12, 24⟩ ⟨.nein, .ja, .ja, .ja⟩ 72674 = some (72673, 72673) ∧
      ersatzJeEinheitCent ⟨2026, 12, 24⟩ ⟨.ja, .ja, .ja, .ja⟩ 72674 = some (72674, 72674) ∧
      ersatzJeEinheitCent ⟨2026, 12, 24⟩ ⟨.ja, .offen, .ja, .ja⟩ 100000 = some (72673, 100000) ∧
      ersatzJeEinheitCent ⟨2001, 12, 31⟩ ⟨.nein, .nein, .nein, .nein⟩ 5 = none ∧
      ersatzJeEinheitCent ⟨2002, 1, 1⟩ ⟨.nein, .nein, .nein, .nein⟩ 5 = some (5, 5) := by decide

/-! ## § 661: Kurswert -/

/-- § 661: Ort und Zeit, deren Kurswert für die Umrechnung maßgebend ist: Satz 1 die Ankunft des Schiffes am Bestimmungsort; wird der nicht erreicht, gilt § 658 Abs 2 sinngemäß (nur der Ort). Beim Schiffsverlust ergibt sich keine Ankunft.

@key p661/t1/satz1
@key p661/t1/satz2 -/
def bezugKurs661 (r : Reiseverlauf658) : Ort658 × Zeit658 :=
  (ort658 r, zeit658 r .nein)

/-- **Befund (§ 661):** Es ist immer die Ankunft, außer beim Schiffsverlust; der Ort ist der des § 658 Abs 2. -/
theorem kurs_661_gdw (r : Reiseverlauf658) :
    (bezugKurs661 r).1 = ort658 r ∧ ((bezugKurs661 r).2 = .ankunft ↔ r ≠ .schiffsverlust) := by
  cases r <;> decide

end AustrianLawLean.UGB.ErsatzHoeheHoechstbetrag
