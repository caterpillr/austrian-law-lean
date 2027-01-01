import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Kontrollinitiativegesetz: Kontrollinitiative, Antragsvoraussetzungen, Entscheidungsfrist, Ergänzung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Kontrollinitiativegesetz (Gesetzesnummer 20000516), Gesamtfassung vom 2. Jänner 2027
(Zwischenspeicher des Projekts, abgerufen am 2. Jänner 2027).
Fassung: § 1 (`LST40008226`), § 2 (`LST40008227`), § 5 (`LST40008230`). Seit 9. Februar 2012 gilt § 1 in dieser Fassung, seit 29. März 1990 § 2 und § 5.

Ergänzend gelesen: § 3 (`LST40008228`), § 4 (`LST40021352`, seit 1. September 2017).
Zu § 1 Abs 3 gilt die Fassung bis 8. Februar 2012 (`LST40021584`) mit demselben Satz „mindestens 2 v.H.“ fort: die Schwelle
gilt also seit 1990 unverändert (für Abs 3 im RIS nachgelesen, Abs 1 und 2 wurden 2012 geändert).

**§ 1 Abs 3 und § 2 Abs 2:** Eine Kontrollinitiative liegt vor, wenn sie von „mindestens 2 v.H. der zum Landtag Wahlberechtigten“
gestellt und unterzeichnet wird.
**§ 3 Abs 1 und § 4 Abs 2:** Unterzeichnen darf nur, wer zum Landtag wahlberechtigt ist; Mehrfacheintragungen gelten als eine Eintragung.
**§ 5 Abs 1:** Die Landesregierung entscheidet „binnen vier Wochen“ mit Bescheid, ob der Antrag den Voraussetzungen der §§ 1 bis 4 entspricht.
**§ 5 Abs 4:** Fehlen aus formalen Gründen Unterstützungserklärungen, kann der Antrag „binnen sechs Wochen nochmals eingebracht“ werden.

Rechtsprechung: Keine. Die RIS-Abfrage nach „Kontrollinitiative“ (Vwgh, Lvwg, Vfgh, Justiz) ergab am 2. Jänner 2027 keinen Treffer.

## Spannungen

Keine belegte Spannung.

## Befunde

* Die Schwelle ist ohne Rundung erreicht, wenn die Zahl der gültigen Unterstützer mindestens ein Fünfzigstel der Wahlberechtigten beträgt.
  Bei 1 000 Wahlberechtigten genügen 20 Unterstützer, 19 reichen nicht.
* Wer nur mit Formfehlern einbringt, hat nach § 5 Abs 4 eine zweite Frist. Ob die Frist mit dem Bescheid oder mit einem anderen Tag beginnt,
  sagt der Text nicht; das Modell rechnet ab dem Tag, den der Aufrufer angibt.

## Annahmen

* Die Zahl der Wahlberechtigten und die Zahl der gültigen Unterstützer (eine Person einmal, § 4 Abs 2; nur Wahlberechtigte, § 3 Abs 1)
  sind Eingaben. Das Modell prüft sie nicht nach.
* Der Beginn der Entscheidungsfrist (§ 5 Abs 1) ist das Einlangen des Antrags. Der Text nennt keinen Anfang: Lesart.
* Der Beginn der Nachreichungsfrist (§ 5 Abs 4) ist die Zustellung des Bescheids. Der Text nennt keinen Anfang: Lesart.
* Ob ein Fristende auf einen freien Tag rückt, bleibt offen, solange nicht feststeht, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt
  (`Fristende.endeAvgOderArt5`).

## Nicht modelliert

* § 1 Abs 1 und 2 (Begriff der Kontrollinitiative, Kontrollobjekte nach Art 50 Abs 1 L-VG): Verfassungs- und Begriffsbestimmungen, keine Rechnung.
* § 2 Abs 3 (Antrag an die Landesregierung), § 3 Abs 2 (Wahlrechtsbestätigung durch die Gemeinde, Glaubhaftmachung): Verfahrensregeln ohne Rechnung.
* § 4 Abs 1, 3, 4 (Angaben auf den Listen, Nummerierung, Formulare): nur als Pflichtfeld `listen` in `AntragInhalt` erfasst; die einzelnen Angaben
  prüft das Modell nicht.
* § 5 Abs 2 und 3 (Verlautbarung, Übermittlung an den Landesrechnungshof „unverzüglich“): keine Zahl, kein Fristende.
* § 6 (Bericht, Geheimhaltung von Betriebsgeheimnissen, Ergebnis an den Landtag), § 7 (Abgabenfreiheit), § 8 (Kosten), § 8a (Bezeichnungen),
  § 9 und § 9a (Inkrafttreten und Novellen): kein Rechtsfolgenbezug, den dieses Modul braucht.

## Geltungsbeginn

Inkrafttreten nach § 9: das Gesetz gilt seit 29. März 1990 (RIS). Die Schwelle von 2 v.H. gilt seit 1990 unverändert (die Änderung 2012 betrifft Abs 1 und 2). Die Fristen des § 5 stehen seit 1990 im Text. Vor 1990 gibt es dieses Gesetz nicht, deshalb braucht das Modell keinen früheren Stichtag.

-/

-- Modultabelle: §§ 1, 5 Steiermärkisches Kontrollinitiativegesetz: 2 v.H.-Schwelle, Antragsvoraussetzungen, Entscheidungsfrist | `erreicht_iff_fuenfzigstel`, `entspricht_verlangt_schwelle`

namespace AustrianLawLean.StmkKontrollG

open AustrianLawLean.Grundlagen

/-- Ob die Zahl der gültigen Unterstützer mindestens 2 v.H. der zum Landtag Wahlberechtigten erreicht (§ 1 Abs 3, § 2 Abs 2).
    Kreuzmultiplikation statt Bruch: `2 · w ≤ 100 · s`, ohne Rundung, weil das Gesetz keine vorsieht.
    `wahlberechtigte` zählt alle zum Landtag Wahlberechtigten, `unterstuetzer` jede Person nur einmal (§ 4 Abs 2) und nur, wenn sie
    wahlberechtigt ist (§ 3 Abs 1). @key 20000516/p1/abs3 -/
def erreichtZweiProzent (wahlberechtigte unterstuetzer : Nat) : Bool :=
  decide (2 * wahlberechtigte ≤ 100 * unterstuetzer)

/-- Die Schwelle ist erreicht, wenn die Unterstützer mindestens ein Fünfzigstel der Wahlberechtigten sind. @key 20000516/p1/abs3 -/
theorem erreicht_iff_fuenfzigstel (w s : Nat) :
    erreichtZweiProzent w s = true ↔ w ≤ 50 * s := by
  simp only [erreichtZweiProzent, decide_eq_true_eq]
  constructor <;> intro h <;> omega

/-- Mehr Unterstützer bleiben über der Schwelle: ein Antrag, der sie einmal erreicht hat, verliert sie nicht durch weitere Eintragungen. -/
theorem kontrollinitiative_erreicht_monoton (w s s' : Nat) (h : s ≤ s') (hs : erreichtZweiProzent w s = true) :
    erreichtZweiProzent w s' = true := by
  simp only [erreichtZweiProzent, decide_eq_true_eq] at hs ⊢
  omega

/-- Beispiele an den Grenzen: 1 000 Wahlberechtigte brauchen 20 Unterstützer, 19 reichen nicht; 1 001 brauchen 21 (2 v.H. von 1 001 sind 20,02). -/
example : erreichtZweiProzent 1000 20 = true ∧ erreichtZweiProzent 1000 19 = false ∧
    erreichtZweiProzent 1001 20 = false ∧ erreichtZweiProzent 1001 21 = true := by
  decide

/-- Angaben nach § 2 Abs 1 lit a bis d und nach § 4 Abs 1 und 3 (Tatsachen, Pflichtfelder; kein Standardwert).
    Lit d verlangt zwei Wahlberechtigte: den Zustellungsbevollmächtigten und seinen Stellvertreter. -/
structure AntragInhalt where
  /-- § 2 Abs 1 lit a: die Erklärung, dass eine Gebarungskontrolle verlangt wird. -/
  erklaerung : Bool
  /-- § 2 Abs 1 lit b: das Kontrollobjekt. -/
  kontrollobjekt : Bool
  /-- § 2 Abs 1 lit c: die Begründung mit Inhalt und Umfang. -/
  begruendung : Bool
  /-- § 2 Abs 1 lit d: der Zustellungsbevollmächtigte. -/
  zustellungsbevollmaechtigter : Bool
  /-- § 2 Abs 1 lit d: der Stellvertreter. -/
  stellvertreter : Bool
  /-- § 4 Abs 1 und 3: Listen mit Unterschrift, Name, Geburtsdatum und Adresse, Erklärung und Kontrollobjekt auf jedem Blatt, Nummerierung. -/
  listen : Bool

/-- Alle Angaben des Antrags liegen vor (§ 2 Abs 1, § 4 Abs 1 und 3). -/
def inhaltVollstaendig (a : AntragInhalt) : Bool :=
  a.erklaerung && a.kontrollobjekt && a.begruendung && a.zustellungsbevollmaechtigter && a.stellvertreter && a.listen

/-- Entspricht der Antrag den Voraussetzungen der §§ 1 bis 4 (§ 5 Abs 1)? Das verlangt vollständige Angaben und genug Unterstützer.
    Ob jemand wahlberechtigt ist und ob eine Eintragung doppelt ist, geht in die Zahl `unterstuetzer` ein, nicht hierher. -/
def entsprichtVoraussetzungen (a : AntragInhalt) (wahlberechtigte unterstuetzer : Nat) : Bool :=
  inhaltVollstaendig a && erreichtZweiProzent wahlberechtigte unterstuetzer

/-- Ein Antrag, der die Schwelle erfüllt, braucht auch die Schwelle: `entsprichtVoraussetzungen` verlangt `erreichtZweiProzent`. -/
theorem entspricht_verlangt_schwelle (a : AntragInhalt) (w s : Nat)
    (h : entsprichtVoraussetzungen a w s = true) : erreichtZweiProzent w s = true := by
  simp only [entsprichtVoraussetzungen, Bool.and_eq_true] at h
  exact h.2

/-- Ohne Blattangaben und Listen (§ 4 Abs 3) entspricht der Antrag nie den Voraussetzungen: das Fehlen einer Pflichtangabe ist kein „nein“ der Schwelle, sondern ein Mangel. -/
theorem ohne_listen_kein_antrag (a : AntragInhalt) (w s : Nat) (h : a.listen = false) :
    entsprichtVoraussetzungen a w s = false := by
  simp [entsprichtVoraussetzungen, inhaltVollstaendig, h]

/-- Beispiel: vollständige Angaben, 1 000 Wahlberechtigte, 20 Unterstützer: entspricht. Ohne Stellvertreter nicht. -/
example : entsprichtVoraussetzungen ⟨true, true, true, true, true, true⟩ 1000 20 = true ∧
    entsprichtVoraussetzungen ⟨true, true, true, true, false, true⟩ 1000 20 = false := by
  decide

/-- Frist der Landesregierung, mit Bescheid zu entscheiden (§ 5 Abs 1: „binnen vier Wochen“): vier Wochen nach dem Einlangen des Antrags.
    Der Text nennt den Anfang nicht (Lesart). Das Ende hängt an der offenen Frage, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt. @key 20000516/p5/abs1 -/
def entscheidungsfrist (eingelangt : Datum) : Fristende.Ende :=
  Fristende.endeAvgOderArt5 (Datum.plusTage eingelangt 28)

/-- Ob eine Frist von `beginn` bis `ende` den Zeitraum 22. März bis 30. April 2020 berührt (COVID-19-Gesetze): dann ist das Ende `offen`. -/
def beruehrtFruehjahr2020 (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Ob die Entscheidung am Tag `tag` noch rechtzeitig ist (§ 5 Abs 1). Vor 2000 rechnet das Modell nicht (`Datum.toTag` zählt ab 2000);
    eine Frist im Zeitraum 22. März bis 30. April 2020 ist `offen`. -/
def entscheidungRechtzeitig (eingelangt tag : Datum) : Wertung.Wertung :=
  if Datum.lt eingelangt ⟨2000, 1, 1⟩ || Datum.lt tag ⟨2000, 1, 1⟩ || beruehrtFruehjahr2020 eingelangt (Datum.plusTage eingelangt 28) then .offen
  else (entscheidungsfrist eingelangt).rechtzeitig tag.toTag

/-- Beispiel: Einlangen Montag, 2. März 2026. Vier Wochen später ist Montag, 30. März 2026, kein freier Tag. Am 31. März ist es zu spät. -/
example : entscheidungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧
    entscheidungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide

/-- Frist für die ergänzte Einbringung (§ 5 Abs 4: „binnen sechs Wochen nochmals eingebracht“), sechs Wochen nach der Zustellung des Bescheids.
    Der Text nennt den Anfang nicht (Lesart). @key 20000516/p5/abs4 -/
def nachreichungsfrist (bescheid : Datum) : Fristende.Ende :=
  Fristende.endeAvgOderArt5 (Datum.plusTage bescheid 42)

/-- Ob die ergänzte Einbringung am Tag `tag` rechtzeitig ist (§ 5 Abs 4). -/
def nachreichungRechtzeitig (bescheid tag : Datum) : Wertung.Wertung :=
  if Datum.lt bescheid ⟨2000, 1, 1⟩ || Datum.lt tag ⟨2000, 1, 1⟩ || beruehrtFruehjahr2020 bescheid (Datum.plusTage bescheid 42) then .offen
  else (nachreichungsfrist bescheid).rechtzeitig tag.toTag

/-- Beispiel: Bescheid am Montag, 2. März 2026. Sechs Wochen später ist Montag, 13. April 2026 (kein freier Tag). -/
example : nachreichungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧
    nachreichungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by
  decide

end AustrianLawLean.StmkKontrollG
