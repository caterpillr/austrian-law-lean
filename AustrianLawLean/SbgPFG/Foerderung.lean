/-!
# Salzburger Parteienförderungsgesetz: Jahresbetrag aus Sockel und Steigerung, Antragsfrist (§§ 3, 4)

Fassung: RIS, Landesrecht Salzburg, Salzburger Parteienförderungsgesetz (Gesetzesnummer 10000389), konsolidierte Fassung vom
21. Dezember 2026, StF LGBl Nr 79/1981, letzte Änderung LGBl Nr 133/2025. Landesrecht im RIS hat keine Dokumentnummer je
Paragraph; die Zitate sind über die Gesetzesnummer und den Stand des Abrufs belegt.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 3 Abs 2:** „Die Parteienförderung ist bis längstens 1. September des Jahres zu beantragen, das dem Jahr, für das die Förderung
  begehrt wird, vorangeht.“
* **§ 4 Abs 1:** „Der Jahresbetrag der Parteienförderung umfaßt den Sockelbetrag und den Steigerungsbetrag.“
* **§ 4 Abs 2:** „Der Sockelbetrag ist unabhängig von der im Salzburger Landtag gegebenen Mandatszahl; er beträgt für die
  Landtagspartei 112.950 €.“
* **§ 4 Abs 3:** „Der Steigerungsbetrag ist so zu berechnen, dass der Landtagspartei je ihr zugehörigem Mitglied des Salzburger
  Landtages, das in einem ihrer Wahlvorschläge für die letzte Landtagswahl enthalten war, ein Betrag in der Höhe des 1,11-Fachen des
  Sockelbetrages zusteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert sind: der Jahresbetrag der Landtagspartei aus Sockel und Steigerung (§ 4 Abs 1 bis 3), mit dem Sockel als festem Betrag
des Gesetzes und der Steigerung je Mitglied, und die Antragsfrist 1. September des Vorjahres (§ 3 Abs 2).

**Lesarten:**
* Die Zahl der Mitglieder, die in einem Wahlvorschlag enthalten waren, ist eine Eingabe. Das Gesetz zählt sie nicht nach den
  Abgeordneten im Landtag, sondern nach dem Wahlvorschlag (§ 4 Abs 3).
* Die Frist nach § 3 Abs 2 ist ein Stichtag. Eine Verschiebung auf einen Werktag sagt der Text nicht; das Modell verschiebt nichts.
* Die Landtagspartei im Sinne des § 4 Abs 2 ist eine Eingabe (`landtagsvertreten`); die Frage, ob die Partei im Landtag vertreten
  ist, beantwortet das Modell nicht aus der Mandatszahl.
* Ohne Vertretung im Landtag gibt es nach dem Modell keinen Betrag (`jahresbetragCent` ist 0). Das Gesetz sagt dafür, dass die
  Förderung „für die Landtagspartei“ gilt; der Schluss auf 0 ist die Lesart.

## Rechtsprechung

Nicht abgefragt: Die Judikatur zu Landesrecht (`--land Salzburg`) ist in dieser Runde nicht abgerufen. Keine Aussage dieses Moduls
stützt sich auf eine Entscheidung.

## Befunde

* **Der Sockel ist ein fester Betrag ohne Mandatszahl (`sockel_ohne_mitglieder`):** Nach § 4 Abs 2 ist er für jede Landtagspartei
  gleich, gleich wie viele Abgeordnete sie hat. Das Modell kennt die Mandatszahl nicht als Eingabe; der Satz zeigt nur den Sockel
  ohne Steigerung.
* **Die Steigerung ist exakt ganzzahlig in Cent (`steigerung_exakt`):** Das 1,11-Fache von 112 950 Euro ist 125 374,50 Euro je
  Mitglied; das Modell rechnet ohne Rundung.
* **Die Antragsfrist liegt vor dem Jahr, für das gefördert wird (`frist_grenze`):** Für das Förderjahr 2027 ist der Antrag am
  1. September 2026 noch rechtzeitig, am 2. September 2026 nicht mehr, und ein Antrag im Jahr 2027 selbst ist verspätet.

## Nicht modelliert

* § 1 (Landtagsparteien) und § 2 (Antragsteller, zustellungsbevollmächtigter Vertreter).
* § 3 Abs 1 und Abs 3 (Antragsform, Vierteljahresraten), § 3 Abs 2 Satz 2 (Dreimonatsfrist für neu im Landtag vertretene Parteien),
  § 4 Abs 5 (Mandatsstand im Wahljahr).
* § 4 Abs 2a (ein Abgeordneter in mehreren Parteien: nur eine Partei hat Anspruch auf den Sockel).
* § 5 bis § 14 (Kürzung, Verwendung, Rückzahlung, Prüfung, Offenlegung, Fraktionenförderung, Wahlwerbungskostenbeitrag und dessen Höhe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgPFG.Foerderung

/-- § 4 Abs 2: Sockelbetrag in Cent (112 950 Euro). -/
def sockelCent : Nat := 11295000

/-- § 4 Abs 3: Steigerungsbetrag je Mitglied in Cent, das 1,11-Fache des Sockelbetrages, ganzzahlig gerechnet. -/
def steigerungJeMitgliedCent : Nat := 111 * sockelCent / 100

/-- Eine Landtagspartei für die Förderung. `landtagsvertreten` und die Zahl der Mitglieder sind Eingaben. -/
structure Landtagspartei where
  /-- § 4 Abs 2: die Partei ist im Salzburger Landtag vertreten (Tatsache). -/
  landtagsvertreten : Bool
  /-- § 4 Abs 3: Mitglieder des Landtages, die in einem Wahlvorschlag der Partei enthalten waren (Tatsache). -/
  mitglieder : Nat

/-- § 4 Abs 1 bis 3: Jahresbetrag in Cent, Sockel plus Steigerung je Mitglied; ohne Vertretung im Landtag kein Betrag. -/
def jahresbetragCent (p : Landtagspartei) : Nat :=
  if p.landtagsvertreten then sockelCent + p.mitglieder * steigerungJeMitgliedCent else 0

/-- § 3 Abs 2 Satz 1: der Antrag ist bis längstens 1. September des Jahres zu stellen, das dem Förderjahr vorangeht.
Eingegeben werden das Jahr des Antrags, das Förderjahr, Monat und Tag des Antrags. Ein Antrag im Förderjahr selbst ist verspätet;
der Stichtag wird nicht verschoben (Lesart). Die Dreimonatsfrist für neu im Landtag vertretene Parteien (§ 3 Abs 2 Satz 2)
ist nicht modelliert. -/
def rechtzeitig (antragJahr förderJahr monat tag : Nat) : Bool :=
  decide (antragJahr + 1 < förderJahr ∨ (antragJahr + 1 = förderJahr ∧ (monat ≤ 8 ∨ (monat = 9 ∧ tag ≤ 1))))

/-! ## Sätze -/

/-- § 4 Abs 2: der Sockel ist ohne Mitglieder im Wahlvorschlag der volle Sockelbetrag. Das Modell kennt keine Mandatszahl als Eingabe,
deshalb hängt der Sockel dort auch nicht davon ab (der Satz beweist nur den Fall ohne Steigerung). -/
theorem sockel_ohne_mitglieder :
    jahresbetragCent { landtagsvertreten := true, mitglieder := 0 } = sockelCent := by
  decide

/-- § 4 Abs 3: das 1,11-Fache des Sockelbetrages ist genau ganzzahlig, keine Rundung nötig. -/
theorem steigerung_exakt : 111 * sockelCent % 100 = 0 ∧ steigerungJeMitgliedCent = 12537450 := by
  decide

/-- § 4 Abs 1 bis 3, Beispiel: eine im Landtag vertretene Partei mit zwei Mitgliedern im Wahlvorschlag. -/
example : jahresbetragCent { landtagsvertreten := true, mitglieder := 2 } = 11295000 + 2 * 12537450 := by
  decide

/-- § 4 Abs 1 bis 3: mehr Mitglieder im Wahlvorschlag senken den Jahresbetrag nie (er steigt oder bleibt gleich). -/
theorem jahresbetrag_nie_sinkend (a b : Nat) (h : a ≤ b) :
    jahresbetragCent { landtagsvertreten := true, mitglieder := a } ≤
      jahresbetragCent { landtagsvertreten := true, mitglieder := b } := by
  unfold jahresbetragCent steigerungJeMitgliedCent sockelCent
  simp only [ite_true]
  have := Nat.mul_le_mul_right 12537450 h
  omega

/-- § 4 Abs 2, Grenzfall: ohne Vertretung im Landtag gibt es keinen Sockel, auch nicht mit Mitgliedern im Wahlvorschlag. -/
example : jahresbetragCent { landtagsvertreten := false, mitglieder := 5 } = 0 := by
  decide

/-- § 3 Abs 2: für das Förderjahr 2027 ist ein Antrag am 1. September 2026 noch rechtzeitig, am 2. September 2026 nicht mehr,
und ein Antrag im Förderjahr selbst (am 1. Jänner 2027) ist verspätet. -/
theorem frist_grenze :
    rechtzeitig 2026 2027 9 1 = true ∧ rechtzeitig 2026 2027 9 2 = false ∧ rechtzeitig 2027 2027 1 1 = false := by
  decide

end AustrianLawLean.SbgPFG.Foerderung
