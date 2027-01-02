/-!
# Salzburg: Verlangen auf Einsetzung, Ausschluss der Öffentlichkeit und Einwendungen (LT-UAVO § 1 Abs 1 und 4, § 8 Abs 2, § 17 Abs 2)

Keine Rechtsauskunft. Siehe README.

Quelle: Landtagsuntersuchungsausschüsse-Verfahrensordnung (Salzburg, Gesetzesnummer 10001125), geltende Fassung am
2. Jänner 2027, RIS. Dokumentnummern: § 1 `LSB40009259` (seit 1. Mai 2008; vorher `LSB12014201`), § 8 `LSB40000340`
(seit 15. September 1999), § 17 `LSB40009262` (seit 1. Mai 2008; vorher `LSB12014217`). Die Fassung von 1999 für § 1 und § 17
ist nicht verglichen.

Wortlaut (wörtlich):
* **§ 1 Abs 1 (Auszug):** „kann ein Viertel der Mitglieder des Landtages fallweise die Einsetzung eines Untersuchungsausschusses verlangen.“
* **§ 1 Abs 1 (zweiter Satz):** „Ein derartiges Verlangen kann auch von jeder Landtagspartei einmal in einer Gesetzgebungsperiode gestellt werden.“
* **§ 1 Abs 4:** „Bis zur abschließenden Behandlung des Berichtes des Untersuchungsausschusses gemäß § 19 kann ein Verlangen auf Einsetzung eines anderen Untersuchungsausschusses nicht gestellt werden.“
* **§ 8 Abs 2 (erster Satz):** „Auf Verlangen der Mehrheit der Mitglieder des Untersuchungsausschusses ist die Öffentlichkeit ausgeschlossen, wenn überwiegende schutzwürdige Interessen der Allgemeinheit dies gebieten.“
* **§ 17 Abs 2 (Auszug):** „Diese können binnen drei Tagen nach Einsichtnahme gegen Fehler der Übertragung Einwendungen erheben.“

## Geltungsbeginn

Die Funktionen gelten für die geltende Fassung (§ 1 und § 17 seit 1. Mai 2008, § 8 seit 15. September 1999 in dieser Fassung).
Einsetzungen nach der früheren Fassung von § 1 sind nicht verglichen.

## Lesarten

**Partei ohne Viertel (§ 1 Abs 1 zweiter Satz):** Der Text sagt, das Verlangen „kann auch von jeder Landtagspartei einmal“
gestellt werden. Ob eine Partei dafür ein eigenes Viertel der Mitglieder braucht, sagt er nicht. Das Modell nimmt an, dass
eine Landtagspartei (Eingabe `istLandtagspartei`) allein verlangen kann, einmal je Periode; das ist eine Lesart, nicht offen
gelassen, und sie steht unter dieser Annahme.

**Tage der Einwendung (§ 17 Abs 2):** Der Text nennt „drei Tage“ ohne Angabe, ob Werktage oder Kalendertage und ob ein Ende
an einem arbeitsfreien Tag verschoben wird. Bis zum dritten Tag ist die Einwendung rechtzeitig. Danach ist sie verspätet, wenn
der dritte Tag ein Arbeitstag war; war er arbeitsfrei, antwortet das Modell `none` (offen).

**Viertel ohne Rundung (§ 1 Abs 1):** Wie beim Nachbarn Kärnten: `n ≤ 4 · k`. Der Text sagt nichts zu Bruchteilen.

## Rechtsprechung

Abfrage im RIS nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): keine Entscheidung, die §§ 1, 8 oder 17 dieser Verfahrensordnung
auslegt. Die Funktionen sind der Gesetzeswortlaut.

## Befunde

* **Keine zweite Einsetzung während eines laufenden Berichts (`verlangen_sperre_bericht`):** Solange der Bericht eines früheren
  Ausschusses nicht abschließend behandelt ist, kann auch ein Viertel kein neues Verlangen stellen (§ 1 Abs 4).
* **Partei nur einmal je Periode (`partei_zweites_mal_nicht`):** Eine Partei, die schon verlangt hat, kann kein zweites Mal
  allein verlangen. Ein Viertel der Mitglieder bleibt davon unberührt (§ 1 Abs 1).
* **Mehrheit der Mitglieder, nicht der Anwesenden (`ausschluss_mehrheit_der_mitglieder`):** Bei acht Mitgliedern genügen
  fünf, vier sind nicht die Mehrheit (§ 8 Abs 2).
* **Drei Tage, Grenzfall (`einwendung_drei_tage`):** Am dritten Tag ist die Einwendung noch rechtzeitig. Am vierten ist sie
  nur dann sicher verspätet, wenn der dritte Tag ein Arbeitstag war (§ 17 Abs 2, siehe Lesart).

## Nicht modelliert

* § 1 Abs 1: Der Gegenstand muss zum selbstständigen Wirkungsbereich des Landes gehören; das ist hier als erfüllt
  angenommen (keine Eingabe).
* § 1 Abs 2: Der Antrag auf Festlegung des Gegenstandes ist gleichzeitig mit dem Verlangen einzubringen; das Modell nimmt
  das als erfüllt an (keine Eingabe). Gegen den Willen der Antragsteller wird der Gegenstand nur konkretisiert oder erweitert,
  wenn der Kern unberührt bleibt und keine wesentliche Verzögerung zu erwarten ist: Wertung des Landtages, nicht modelliert.
* § 1 Abs 3 (Einladung des Richters) und § 2 (Bildung, Vorsitz, Ersatzmitglieder): keine Schwelle und keine Frist.
* § 8 Abs 2 zweiter Satz (der Richter schließt aus, wenn überwiegende Interessen des Einzelnen, Betriebs- oder Geschäftsgeheimnisse
  oder die wahrheitsgemäße Aussage es erfordern): Wertung des Richters, kein Eingabewert.
* § 8 Abs 3 (Befragung eines Bediensteten nach Entbindung von der Amtsverschwiegenheit): Bedingung, nicht modelliert.
* § 11 (Aussageverweigerungsgründe) und § 12 (Glaubhaftmachung): Tatsachen und Wertungen, nicht modelliert.
* § 9 Abs 2 (Ordnungsstrafe, Vorführung) und § 9 Abs 5 (Reisekosten): Beträge stehen nicht im Gesetz.
* § 16 (Zwangsmaßnahmen, Strafprozessordnung §§ 159 ff) und § 19 Abs 2 (eigene Bewertungen im Bericht): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: LT-UAVO Salzburg § 1 Abs 1 und 4, § 8 Abs 2, § 17 Abs 2: Einsetzung, Sperre, Ausschluss der Öffentlichkeit, Einwendung | `verlangenMoeglich`, `ausschlussVerlangbar`, `einwendungInFrist`

namespace AustrianLawLean.SbgLTUAVO.Einsetzung

/-- Ein Viertel der Mitglieder (§ 1 Abs 1): `k` von `n` erreichen es genau dann, wenn `n ≤ 4 · k` (Lesart: ohne Rundung). -/
def viertelErreicht (n k : Nat) : Bool := decide (n ≤ 4 * k)

/-- Verlangen auf Einsetzung (§ 1 Abs 1 und 4; angenommen ist ein Gegenstand des selbstständigen Wirkungsbereiches des
    Landes): Ein früherer Bericht muss abschließend behandelt sein
    (`berichtAbgeschlossen`), und es verlangt ein Viertel der `n` Mitglieder oder eine Landtagspartei
    (`istLandtagspartei`), die noch nicht verlangt hat (`parteiSchonGestellt = false`; Lesart, siehe Kopf). -/
def verlangenMoeglich (n k : Nat) (istLandtagspartei parteiSchonGestellt berichtAbgeschlossen : Bool) : Bool :=
  berichtAbgeschlossen && (viertelErreicht n k || (istLandtagspartei && !parteiSchonGestellt))

/-- Mehrheit für den Ausschluss der Öffentlichkeit auf Verlangen (§ 8 Abs 2 erster Satz): die Mehrheit der `mitglieder`
    des Ausschusses, also mehr als die Hälfte (`mitglieder < 2 · ja`), nicht der Anwesenden. Ob überwiegende schutzwürdige
    Interessen der Allgemeinheit es gebieten (die Bedingung des Satzes), prüft die Funktion nicht; das ist eine Wertung. -/
def ausschlussVerlangbar (mitglieder ja : Nat) : Bool :=
  decide (mitglieder < 2 * ja)

/-- Einwendung gegen die Übertragung (§ 17 Abs 2): binnen drei Tagen nach der Einsichtnahme. `dritterTagArbeitsfrei`: der
    dritte Tag ist ein Samstag, Sonntag oder Feiertag. Dann ist eine spätere Einwendung offen (`none`), weil der Text eine
    Verschiebung weder anordnet noch ausschließt. -/
def einwendungInFrist (tageSeitEinsicht : Nat) (dritterTagArbeitsfrei : Bool) : Option Bool :=
  if tageSeitEinsicht ≤ 3 then some true else if dritterTagArbeitsfrei then none else some false

-- Einsetzung (§ 1 Abs 1 und 4)

theorem viertel_36_neun : viertelErreicht 36 9 = true ∧ viertelErreicht 36 8 = false := by
  decide

theorem verlangen_viertel_ohne_partei : verlangenMoeglich 36 9 false false true = true ∧
    verlangenMoeglich 36 8 false false true = false := by
  decide

/-- Landtagspartei, die noch nicht verlangt hat, kann auch ohne Viertel verlangen (Lesart). -/
theorem partei_allein_lesart : verlangenMoeglich 36 8 true false true = true := by
  decide

/-- Keine Partei ohne Eingabe: acht Abgeordnete ohne Landtagspartei genügen nicht. -/
theorem keine_partei_keine_einsetzung : verlangenMoeglich 36 8 false false true = false := by
  decide

theorem verlangen_sperre_bericht : verlangenMoeglich 36 9 false false false = false := by
  decide

/-- Eine Partei, die schon verlangt hat, braucht ein Viertel: acht von 36 Mitgliedern genügen dann nicht. -/
theorem partei_zweites_mal_nicht : verlangenMoeglich 36 8 true true true = false := by
  decide

-- Ausschluss der Öffentlichkeit (§ 8 Abs 2)

theorem ausschluss_mehrheit_der_mitglieder : ausschlussVerlangbar 8 4 = false ∧
    ausschlussVerlangbar 8 5 = true := by
  decide

/-- Mehr als die Hälfte: bei sieben Mitgliedern reichen vier. -/
theorem ausschluss_sieben_vier : ausschlussVerlangbar 7 4 = true ∧ ausschlussVerlangbar 7 3 = false := by
  decide

-- Einwendungen (§ 17 Abs 2)

theorem einwendung_drei_tage : einwendungInFrist 3 false = some true ∧ einwendungInFrist 4 false = some false ∧
    einwendungInFrist 4 true = none := by
  decide

end AustrianLawLean.SbgLTUAVO.Einsetzung
