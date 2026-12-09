import AustrianLawLean.AerzteG.Dokumentation
import AustrianLawLean.AerzteG.Verschwiegenheit

/-!
# Krankenanstalten: Krankengeschichte und Geheimhaltung (§§ 9, 10 KAKuG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Krankenanstalten- und Kuranstaltengesetz (KAKuG,
Gesetzesnummer 10010285): § 9 (`NOR40271164`, seit 1. September 2025), § 10 (`NOR40203841`, seit 25. Mai 2018). Eine
kundgemachte künftige Fassung gibt es nicht (Abfrage beider Paragraphen mit Fassungsdatum 1. Jänner 2027 und
1. Jänner 2030 liefert dieselben Dokumentnummern). Das KAKuG ist ein Grundsatzgesetz (Art 12 B-VG): „Durch die Landesgesetzgebung sind die Krankenanstalten zu
verpflichten“ heißt, dass das Gesetz den Ländern die Mindestinhalte ihrer Landeskrankenanstaltengesetze vorgibt; die
Ausführungsgesetze der Länder sind hier nicht modelliert.

Zitate:
* **§ 10 Abs 1 Z 2 lit a KAKuG:** „Durch die Landesgesetzgebung sind die Krankenanstalten zu verpflichten“ […] „2.
  Krankengeschichten anzulegen, in denen a) die Vorgeschichte der Erkrankung (Anamnese), der Zustand des Pfleglings
  zur Zeit der Aufnahme (status praesens), der Krankheitsverlauf (decursus morbi), die angeordneten Maßnahmen sowie
  die erbrachten ärztlichen und gegebenenfalls zahnärztlichen Leistungen einschließlich Medikation (insbesondere
  hinsichtlich Name, Dosis und Darreichungsform) und Aufklärung des Pfleglings und b) sonstige angeordnete sowie
  erbrachte wesentliche Leistungen, insbesondere der pflegerischen, einer allfälligen psychologischen bzw.
  psychotherapeutischen Betreuung sowie Leistungen der medizinisch-technischen Dienste, darzustellen sind;“.
* **§ 10 Abs 1 Z 3 KAKuG:** „die Krankengeschichten mindestens 30 Jahre, allenfalls in Mikrofilmen in doppelter
  Ausfertigung oder auf anderen gleichwertigen Informationsträgern, deren Lesbarkeit für den Aufbewahrungszeitraum
  gesichert sein muss, aufzubewahren; für Röntgenbilder, Videoaufnahmen und andere Bestandteile von
  Krankengeschichten, deren Beweiskraft nicht 30 Jahre hindurch gegeben ist, sowie bei ambulanter Behandlung kann
  durch die Landesgesetzgebung eine kürzere Aufbewahrungsfrist, mindestens jedoch zehn Jahre vorgesehen werden;“.
* **§ 10 Abs 1 Z 4a KAKuG:** „Pfleglingen Einsicht in ihre Krankengeschichte zu gewähren und nach Maßgabe des Art. 15
  Abs. 3 der Datenschutz-Grundverordnung die Herstellung von Kopien zu ermöglichen;“. **Z 7:** „bei der Führung der
  Krankengeschichte Patientenverfügungen (§ 2 Abs. 1 Patientenverfügungsgesetz, BGBl. I Nr. 55/2006) des Pfleglings zu
  dokumentieren;“.
* **§ 9 Abs 1 Satz 1 KAKuG:** „Für die bei Trägern von Krankenanstalten und in Krankenanstalten beschäftigten Personen
  sowie für die Mitglieder von Ausbildungskommissionen (§ 8 Abs. 4) und für die Mitglieder von Kommissionen gemäß § 8c
  besteht Geheimhaltungspflicht, sofern ihnen nicht schon nach anderen gesetzlichen oder dienstrechtlichen
  Vorschriften eine solche Geheimhaltungspflicht auferlegt ist.“ **Abs 2:** „Durchbrechungen der Geheimhaltungspflicht
  bestimmen sich nach den dienst- oder berufsrechtlichen Vorschriften. Im Übrigen besteht die Geheimhaltungspflicht
  nicht, wenn die Offenbarung des Geheimnisses nach Art und Inhalt durch ein öffentliches Interesse, insbesondere durch
  Interessen der öffentlichen Gesundheitspflege oder der Rechtspflege gerechtfertigt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KAKuG §10" --gericht Justiz --text` (1 Treffer).
* **OGH RS0119345** (`ECLI:AT:OGH0002:2004:RS0119345`, zu § 51 ÄrzteG und § 10 Abs 1 Z 2 KAKuG): „Die
  Dokumentationspflicht trifft jeden Arzt und nicht nur die in Spitälern tätigen Ärzte.“ Die Spitalsregeln stehen
  neben der Dokumentationspflicht der Ärztin oder des Arztes nach § 51 ÄrzteG (siehe `AerzteG.Dokumentation`).

## Befunde

* **Dreißig Jahre, nur ausnahmsweise kürzer (`normale_krankengeschichte_30`, `kuerzere_frist_nie_unter_zehn`):** Die
  Krankengeschichte ist grundsätzlich mindestens 30 Jahre aufzubewahren; nur für Röntgenbilder, Videoaufnahmen und andere
  Bestandteile, deren Beweiskraft nicht 30 Jahre gegeben ist, und bei ambulanter Behandlung darf das Landesrecht eine kürzere
  Frist vorsehen, nie unter zehn Jahren.
* **Zehn Jahre sind die gemeinsame Untergrenze (`untergrenze_wie_aerztegesetz`):** Die unterste Grenze für
  die Landesfrist (zehn Jahre) ist dieselbe wie die Mindestfrist der niedergelassenen Ärztin oder des niedergelassenen Arztes
  nach § 51 Abs 3 ÄrzteG; die Regel der Krankenanstalt ist für die Krankengeschichte dreimal so lang.
* **Aufklärung gehört in die Krankengeschichte (`aufklaerung_ist_pflichtinhalt`):** Die erbrachte Aufklärung des Pfleglings
  ist ausdrücklich Pflichtinhalt der Krankengeschichte (Abs 1 Z 2 lit a).
* **Der Arzt im Spital (`aerztegesetz_ausnahme_wirkt_im_spital`):** Gilt für eine Ärztin im Spital eine Ausnahme von der
  Verschwiegenheit nach § 54 Abs 2 ÄrzteG, so ist auch die Geheimhaltungspflicht nach § 9 KAKuG durchbrochen, denn die
  Durchbrechungen bestimmen sich nach den berufsrechtlichen Vorschriften. Der Satz ist **ausgewiesen**: Er setzt das Ergebnis
  von `AerzteG.Verschwiegenheit.offenbarung` als Wahrheitswert in `geheimhaltung` ein und entfaltet damit § 9 Abs 2 Satz 1.

**Annahmen:** (1) Zehn, 30 Jahre usw. sind ganze Jahre; wann die Frist beginnt, sagt § 10 nicht (siehe
`AerzteG.Dokumentation` zur Lesart). (2) Ob die Beweiskraft eines Bestandteils 30 Jahre gegeben ist, ist eine
Wertung (Parameter).

## Nicht modelliert

* Die Landesausführungsgesetze und die tatsächlich vorgesehenen Fristen je Land (Landesrecht, Tabelle nicht gelesen),
  die Mikrofilmung und Lesbarkeit, die Übermittlung von Kopien an Gerichte und Behörden (Z 4), die Aufbewahrung bei
  Dritten (Abs 5), Kosten der Kopien nach Art 15 Abs 3 DSGVO (Satz 1: eine Kopie ist zur Verfügung zu stellen; Satz 2: für weitere Kopien kann ein
  angemessenes Entgelt verlangt werden; das Modul `DSGVO.Betroffenenrechte` kennt nur die erste Kopie ohne Kosten, § 10 Abs 1 Z 4a
  verweist darauf und gibt nicht selbst eine Regel für das Entgelt).
* Die Ahndung von Zuwiderhandlungen gegen die Geheimhaltung (§ 9 Abs 3), das Verhältnis zum Datenschutzrecht, die Z 1, 4, 5, 6 und 8 des
  § 10 Abs 1 (Vormerke, Übermittlung an Gerichte und Behörden, Mitteilungen, Entnahmen, Widersprüche) und § 10 Abs 3 und 4 (wer die
  Krankengeschichte führt; keine Aufzeichnung psychologischer und psychotherapeutischer Geheimnisse).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KAKuG.Krankengeschichte

/-! ## Pflichtinhalt und Aufbewahrung (§ 10) -/

/-- Pflichtinhalte der Krankengeschichte nach § 10 Abs 1 Z 2 lit a und b und Z 7. -/
inductive Pflichtinhalt where
  | anamnese
  | statusPraesens
  | krankheitsverlauf
  | angeordneteMassnahmen
  | aerztlicheLeistungenMitMedikation
  | aufklaerung
  | sonstigeLeistungenWieMedizinischTechnische
  | patientenverfuegung
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Z 2 lit a und b, Z 7: Alle Pflichtinhalte. -/
def Pflichtinhalt.alle : List Pflichtinhalt :=
  [.anamnese, .statusPraesens, .krankheitsverlauf, .angeordneteMassnahmen, .aerztlicheLeistungenMitMedikation,
   .aufklaerung, .sonstigeLeistungenWieMedizinischTechnische, .patientenverfuegung]

/-- Befund (§ 10 Abs 1 Z 2 lit a): Die Aufklärung des Pfleglings ist Pflichtinhalt der Krankengeschichte. -/
theorem aufklaerung_ist_pflichtinhalt : Pflichtinhalt.aufklaerung ∈ Pflichtinhalt.alle := by
  decide

/-- Der Gegenstand der Aufbewahrung. -/
inductive Bestandteil where
  /-- Die Krankengeschichte (Regelfall). -/
  | krankengeschichte
  /-- Röntgenbild, Videoaufnahme oder anderer Bestandteil, dessen Beweiskraft nicht 30 Jahre hindurch gegeben
      ist (Wertung). -/
  | bestandteilOhneDauerhafteBeweiskraft
  /-- Unterlagen einer ambulanten Behandlung. -/
  | ambulanteBehandlung
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Z 3: Nur für Bestandteile ohne dauerhafte Beweiskraft und bei ambulanter Behandlung darf die
    Landesgesetzgebung eine kürzere Frist vorsehen. -/
def Bestandteil.kuerzerMoeglich : Bestandteil → Bool
  | .krankengeschichte => false
  | .bestandteilOhneDauerhafteBeweiskraft => true
  | .ambulanteBehandlung => true

/-- § 10 Abs 1 Z 3: Eine Aufbewahrungsfrist von `jahre` Jahren entspricht dem Grundsatzgesetz, wenn sie mindestens
    30 Jahre beträgt oder (für die genannten Fälle) mindestens zehn Jahre. -/
def fristZulaessig (b : Bestandteil) (jahre : Nat) : Bool :=
  decide (30 ≤ jahre) || (b.kuerzerMoeglich && decide (10 ≤ jahre))

/-- Befund (§ 10 Abs 1 Z 3): Für die Krankengeschichte selbst ist nur eine Frist ab 30 Jahren zulässig. -/
theorem normale_krankengeschichte_30 (j : Nat) :
    fristZulaessig .krankengeschichte j = true ↔ 30 ≤ j := by
  simp [fristZulaessig, Bestandteil.kuerzerMoeglich]

/-- Befund (§ 10 Abs 1 Z 3): Keine zulässige Frist liegt unter zehn Jahren. -/
theorem kuerzere_frist_nie_unter_zehn (b : Bestandteil) (j : Nat) (h : fristZulaessig b j = true) : 10 ≤ j := by
  cases b <;> simp [fristZulaessig, Bestandteil.kuerzerMoeglich] at h <;> omega

/-- Befund (§ 10 Abs 1 Z 3, § 51 Abs 3 ÄrzteG): Die Untergrenze der kürzeren Landesfrist (zehn Jahre) ist die
    Mindestaufbewahrungsfrist der niedergelassenen Ärztin oder des niedergelassenen Arztes. -/
theorem untergrenze_wie_aerztegesetz :
    fristZulaessig .ambulanteBehandlung AerzteG.Dokumentation.aufbewahrungMindestJahre = true ∧
    fristZulaessig .ambulanteBehandlung (AerzteG.Dokumentation.aufbewahrungMindestJahre - 1) = false := by
  decide

/-- Beispiele für beide Ausgänge: Die Krankengeschichte mit zehn Jahren ist nicht zulässig, eine ambulante
    Behandlung mit zehn Jahren schon, ein Röntgenbild mit neun Jahren nicht. -/
example :
    fristZulaessig .krankengeschichte 10 = false ∧ fristZulaessig .ambulanteBehandlung 10 = true ∧
    fristZulaessig .bestandteilOhneDauerhafteBeweiskraft 9 = false := by
  decide

/-! ## Geheimhaltung (§ 9) -/

/-- Ob die Geheimhaltungspflicht besteht. -/
inductive Geheimhaltung where
  /-- Die Geheimhaltungspflicht gilt. -/
  | gilt
  /-- Die Geheimhaltungspflicht ist durchbrochen (Abs 2). -/
  | durchbrochen
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Durchbrechungen bestimmen sich nach den dienst- oder berufsrechtlichen Vorschriften; im Übrigen
    besteht die Pflicht nicht, wenn die Offenbarung durch ein öffentliches Interesse gerechtfertigt ist. -/
def geheimhaltung (berufsrechtlicheDurchbrechung oeffentlichesInteresseGerechtfertigt : Bool) : Geheimhaltung :=
  if berufsrechtlicheDurchbrechung || oeffentlichesInteresseGerechtfertigt then .durchbrochen else .gilt

/-- Befund (§ 9 Abs 2, § 54 Abs 2 ÄrzteG), ausgewiesen (entfaltet nur § 9 Abs 2 Satz 1: das Ergebnis der Prüfung nach dem
    Ärztegesetz wird als berufsrechtliche Durchbrechung eingesetzt): Eine Ausnahme von der ärztlichen Verschwiegenheit
    durchbricht auch die Geheimhaltung der Ärztin oder des Arztes in der Krankenanstalt. -/
theorem aerztegesetz_ausnahme_wirkt_im_spital (o : AerzteG.Verschwiegenheit.Offenbarung)
    (h : AerzteG.Verschwiegenheit.offenbarung o ≠ .verschwiegenheitGilt) :
    geheimhaltung (decide (AerzteG.Verschwiegenheit.offenbarung o ≠ .verschwiegenheitGilt)) false = .durchbrochen := by
  simp [geheimhaltung, h]

/-- Beispiele für beide Ausgänge. -/
example : geheimhaltung false false = .gilt ∧ geheimhaltung false true = .durchbrochen ∧
    geheimhaltung true false = .durchbrochen := by
  decide

end AustrianLawLean.KAKuG.Krankengeschichte
