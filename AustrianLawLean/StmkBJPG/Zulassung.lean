import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Berufsjägerprüfungsgesetz: Prüfungszulassung und Gebühr

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000871, geltende Fassung am 31. Dezember 2026.
§ 1 (`LST40012462`), § 2 (`LST40012463`), § 3 (`LST40012464`), § 5 (`LST40012466`) und § 6 (`LST40012468`), jeweils in der
Fassung seit 25. Juli 2008 (LGBl. Nr. 77/2008, § 7 Abs 2). Für § 2 gilt die frühere Fassung von 1998 bis 24. Juli 2008,
nicht gelesen. § 5 Abs 2 ist in der Fassung seit 1. Jänner 2002 (LGBl. Nr. 58/2000).

Zitate (wörtlich, gekürzt):
* **§ 1 Abs 1:** „Personen, welche als Berufsjäger tätig werden sollen, haben sich zum Nachweis der erforderlichen Kenntnisse der
  Berufsjägerprüfung zu unterziehen. Nach positiver Ablegung der Prüfung steht ihnen das Recht zur Führung der Berufsbezeichnung
  „Berufsjäger“ zu.“
* **§ 2 (Eingang):** „Zur Prüfung werden nur Personen zugelassen, die folgende Voraussetzungen erfüllen:“
* **§ 2 Z 1:** „Vollendung des 18. Lebensjahres,“
* **§ 2 Z 2:** „körperliche und geistige Eignung,“
* **§ 2 Z 3:** „Zuverlässigkeit und“
* **§ 2 Z 4:** „ordnungsgemäßer Abschluss der Berufsjägerausbildung entsprechend der von der Steirischen Landesjägerschaft erlassenen
  Berufsjäger Ausbildungsordnung.“
* **§ 2 (Aufzählung):** „folgende Voraussetzungen erfüllen:“ verlangt alle vier Punkte zugleich.
* **§ 3 Abs 1:** „Die Prüfung findet mindestens einmal jährlich vor der von der Landesregierung bestellten Prüfungskommission statt.“
* **§ 5 Abs 2:** „Die Landesregierung wird ermächtigt, die Prüfungsgebühr bis zu einem Betrage von EUR 15,– festzusetzen.“

Annahmen (Lesarten, im Modell ausdrücklich):
* **Vollendung des 18. Lebensjahres (§ 2 Z 1):** Lesart: das Lebensjahr ist am 18. Geburtstag vollendet. Für einen am 29. Februar
  Geborenen rechnet das Modell mit `Datum.plusJahre` (28. Februar). Der Wortlaut sagt dazu nichts; das ist eine Lesart.
* **Maßgeblicher Tag:** Der Stichtag (`stichtag`) ist der Tag der Prüfungszulassung, an dem die Voraussetzungen gelten sollen.
  Der Wortlaut sagt nicht, ob der Antrag oder die Entscheidung maßgeblich ist; das Modell nimmt den Stichtag als Eingabe.
* **Eignung, Zuverlässigkeit, Ausbildung (§ 2 Z 2 bis 4):** Die Wertungen sind Eingaben ohne Voreinstellung. Die Ausbildungsordnung
  der Landesjägerschaft ist nicht im RIS, deshalb kann Z 4 nur `offen` oder durch eine Auskunft `ja` sein.
* **Ja heißt nur: keine Voraussetzung fehlt.** Die Zulassung selbst ist eine Entscheidung; der Wortlaut sagt nicht, dass jede
  erfüllte Voraussetzung zur Zulassung zwingt. Das Ergebnis `ja` ist deshalb keine Zusage.
* **Gebühr (§ 5 Abs 2):** Die Obergrenze in Cent (1 500). Die Berufsjägerprüfungs-Verordnung (20000927, § 6 Abs 1) setzt die Prüfungstaxe auf 15 Euro fest; sie ist nicht modelliert.

## Geltungsbeginn

§ 2 gilt in der Fassung seit 25. Juli 2008 (LGBl. Nr. 77/2008, § 7 Abs 2: der Tag nach der Kundmachung). Für Zulassungen vor diesem Tag
ist `voraussetzungen` `offen` (Grenzbeispiel unten: der 24. Juli 2008). § 5 Abs 2 gilt in der Fassung seit 1. Jänner 2002 (LGBl. Nr. 58/2000,
§ 7 Abs 1); die Gebührengrenze von 15 Euro ist für die Fassung ab 2002 geprüft.

## Rechtsprechung

Keine Entscheidung zu diesem Gesetz im Rechtsinformationssystem gefunden (Suche nach dem Titel in Vwgh, Lvwg, Vfgh und Justiz; ohne Treffer).

## Spannungen

Keine.

## Befunde

* Die Voraussetzungen des § 2 gelten alle zugleich. Fehlt eine fest, ist die Zulassung ausgeschlossen, auch wenn andere
  Wertungen offen sind (`voraussetzungen`: feststehend schlägt offen).
* Vor dem 25. Juli 2008 gilt eine frühere Fassung des § 2, die hier nicht gelesen ist. Für Zulassungen vor diesem Tag ist das Ergebnis
  deshalb `offen`, auch wenn die Eingaben eindeutig sind.
* Die Berufsbezeichnung „Berufsjäger“ steht nach der bestandenen Prüfung zu (§ 1 Abs 1). Die Prüfungspflicht selbst ist eine
  Pflicht für Personen, die als Berufsjäger tätig werden sollen; sie ist nicht als Rechenregel modelliert.

## Nicht modelliert

* Berufsjägerprüfungs-Verordnung (20000927): Gesuch um Zulassung bis 1. Juni des Prüfungsjahres mit Beilagen (§ 1 Abs 1), Entscheidung
  des Vorsitzenden und Berufung binnen zwei Wochen (§ 1 Abs 2), Wiederholung nur einmal und frühestens nach einem Jahr (§ 4 Abs 2),
  Prüfungstaxe 15 Euro (§ 6 Abs 1).
* § 3 Abs 1 (mindestens ein Prüfungstermin jährlich).
* § 1 Abs 2 (Bestätigung und Beeidigung als Jagdschutzorgan nach § 34 Steiermärkisches Jagdgesetz 1986): Verweis, nicht gelesen.
* § 2 Z 4 (Berufsjäger-Ausbildungsordnung): nicht im RIS. Der Abschluss der Ausbildung ist eine Eingabe; `nein` ist möglich und im Beispiel benutzt.
* § 3 Abs 2 (Zusammensetzung der Prüfungskommission) und § 4 (Prüfungsstoff): Organisation beziehungsweise Stoffliste ohne Rechtsfolge
  für den Prüfling, die Stoffliste ist kein Regelungsgehalt im Sinne der Ringe.
* § 5 Abs 1 (schriftlicher und mündlicher Teil, öffentliche mündliche Prüfung) und § 6 Abs 1 (Prüfungsvorschriften durch Verordnung,
  nicht gelesen).
* § 6 Abs 2 (Prüfungs- und Einreichungstermine in der „Grazer Zeitung Amtsblatt für die Steiermark“): Die Frist zwischen Einreichung
  und Prüfung steht nicht im Gesetz.
* § 5a Abs 2 und 3 (Anerkennung ausländischer Qualifikationen nach dem Steiermärkischen Berufsregelungen-Gesetz, seit LGBl. Nr. 97/2020):
  eigenes Gesetz, nicht gelesen. Die Anerkennung auch von Ausbildungen aus anderen Bundesländern kann Z 4 berühren; das Modell nimmt Z 4 als Eingabe.
* § 6a (Personenbezogene Bezeichnungen) und § 7 (Inkrafttreten der Novellen): ohne eigene Rechtsfolge.
-/

-- Modultabelle: §§ 2, 5 Steiermärkisches Berufsjägerprüfungsgesetz (Voraussetzungen, Gebührengrenze) | `bjpg_zu_jung_nein`

namespace AustrianLawLean.StmkBJPG

open AustrianLawLean.Grundlagen

/-- Tag, ab dem § 2 in der Fassung von 2008 gilt (LGBl. Nr. 77/2008, § 7 Abs 2). -/
def fassungStichtag : Datum := ⟨2008, 7, 25⟩

/-- § 2 Z 1: Vollendung des 18. Lebensjahres. Vollendet am 18. Geburtstag (Lesart, siehe Dateikopf). -/
def achtzehnVollendet (geburt stichtag : Datum) : Bool :=
  Datum.le (geburt.plusJahre 18) stichtag

/-- Zulassung nach § 2 (alle vier Voraussetzungen zugleich). Ergebnis `ja`: keine Voraussetzung fehlt (keine Zusage). `nein`:
    mindestens eine fehlt fest. `offen` sonst, und für Zulassungen vor dem Stichtag der Fassung 2008. -/
def voraussetzungen (stichtag geburt : Datum) (eignung zuverlaessig ausbildung : Wertung.Wertung) : Wertung.Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else Wertung.Wertung.und (Wertung.Wertung.ofBool (achtzehnVollendet geburt stichtag))
    (Wertung.Wertung.und eignung (Wertung.Wertung.und zuverlaessig ausbildung))

/-- Gebühr: die Obergrenze nach § 5 Abs 2 (bis EUR 15,– = 1 500 Cent) ist eingehalten. -/
def gebuehrImRahmen (cent : Nat) : Bool := cent ≤ 1500

/-- Ausgewiesen: Vor dem Stichtag der Fassung 2008 gibt es für jede Eingabe `offen`. -/
theorem bjpg_vor_fassung_offen (s g : Datum) (e z a : Wertung.Wertung) (h : Datum.lt s fassungStichtag = true) :
    voraussetzungen s g e z a = .offen := by
  simp [voraussetzungen, h]

/-- Ausgewiesen: Fehlt das Mindestalter am Stichtag fest, ist die Zulassung `nein`, auch wenn alle Wertungen offen sind. -/
theorem bjpg_zu_jung_nein (s g : Datum) (e z a : Wertung.Wertung) (h : Datum.lt s fassungStichtag = false)
    (hj : achtzehnVollendet g s = false) : voraussetzungen s g e z a = .nein := by
  have hf : Wertung.Wertung.ofBool (achtzehnVollendet g s) = .nein := by
    simp [hj, Wertung.Wertung.ofBool]
  unfold voraussetzungen
  simp only [h, Bool.false_eq_true, ite_false, hf]
  rfl

example : voraussetzungen ⟨2026, 12, 31⟩ ⟨2008, 6, 15⟩ .ja .ja .ja = .ja := by decide +kernel
example : voraussetzungen ⟨2026, 6, 15⟩ ⟨2008, 6, 15⟩ .ja .ja .ja = .ja := by decide +kernel
example : voraussetzungen ⟨2026, 6, 14⟩ ⟨2008, 6, 15⟩ .ja .ja .ja = .nein := by decide +kernel
example : voraussetzungen ⟨2026, 6, 14⟩ ⟨2008, 6, 15⟩ .offen .offen .offen = .nein := by decide +kernel
example : voraussetzungen ⟨2026, 12, 31⟩ ⟨2008, 6, 15⟩ .ja .nein .offen = .nein := by decide +kernel
example : voraussetzungen ⟨2026, 12, 31⟩ ⟨2008, 6, 15⟩ .ja .ja .offen = .offen := by decide +kernel
example : voraussetzungen ⟨2008, 7, 24⟩ ⟨1990, 1, 1⟩ .ja .ja .ja = .offen := by decide +kernel
example : gebuehrImRahmen 1500 = true := by decide +kernel
example : gebuehrImRahmen 1501 = false := by decide +kernel

end AustrianLawLean.StmkBJPG
