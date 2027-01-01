import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Nachträglich anerkannte Dienstunfälle und Berufskrankheiten: Beginn der Unfallversicherungsleistungen (§§ 166, 173, 182, 190, 232 und Übergangsartikel)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, B-KUVG (Gesetzesnummer `10008215`): § 166 (`NOR12095668`), § 172 (`NOR12095675`), § 173 (`NOR12116113`), § 182 (`NOR12116123`), § 190 (`NOR40146684`), § 232 (`NOR40146685`), Art. 2 (`NOR12161175`), Art. 2 (`NOR12161177`), Art. 2 (`NOR12161180`), Art. 2 (`NOR12161182`), Art. 2 (`NOR12161185`), Art. 2 (`NOR12161189`). BGBl. I Nr. 145 bis 149/2026 ändern diese Bestimmungen nicht.

Zitate:
* **§ 166 Satz 1:** „Die Leistungen nach § 164 Abs. 1 und 2 sind auf Antrag festzustellen.“
* **§ 166 Satz 2:** „Wird der Antrag bis zum 30. Juni 1968 gestellt, so fällt die Leistung mit dem 1. Juli 1967, sonst mit dem der Antragstellung folgenden Monatsersten an.“
* **§ 173 Abs 4 Satz 1:** „Ist eine Person am 1. Dezember 1991 auf Grund der Folgen eines Unfalles, der erst gemäß § 90 Abs. 2 Z 2 bzw. Z 9 in der Fassung des Bundesgesetzes BGBl. Nr. 679/1991 als Dienstunfall anerkannt wird, völlig dienstunfähig, so sind ihr die Leistungen aus der Unfallversicherung zu gewähren, wenn der Versicherungsfall nach dem 30. Juni 1967 eingetreten ist und der Antrag bis 31. Dezember 1992 gestellt wird.“
* **§ 173 Abs 4 Satz 3:** „Wird der Antrag später gestellt, gebühren die Leistungen ab dem auf die Antragstellung folgenden Monatsersten.“
* **§ 173 Abs 6 Satz 1:** „Leidet ein Versicherter am 1. Dezember 1991 an einer Krankheit, die erst auf Grund der Anlage 1 zum Allgemeinen Sozialversicherungsgesetz in der Fassung der 50. Novelle zum Allgemeinen Sozialversicherungsgesetz, BGBl. Nr. 676/1991, als Berufskrankheit anerkannt wird, so sind ihm die Leistungen der Unfallversicherung zu gewähren, wenn der Versicherungsfall nach dem 30. Juni 1967 eingetreten ist und der Antrag bis 31. Mai 1992 gestellt wird.“
* **§ 173 Abs 6 Satz 3:** „Wird der Antrag später gestellt, so gebühren die Leistungen ab dem Tag der Antragstellung.“
* **§ 182 Abs 3 Satz 1:** „Leidet ein Versicherter am 1. August 1996 an einer Krankheit, die erst auf Grund der Anlage 1 zum Allgemeinen Sozialversicherungsgesetz in der Fassung des Bundesgesetzes BGBl. Nr. 411/1996 als Berufskrankheit anerkannt wird, so sind ihm die Leistungen der Unfallversicherung zu gewähren, wenn der Versicherungsfall nach dem 30. Juni 1967 eingetreten ist und der Antrag bis 1. Juli 1997 gestellt wird.“
* **§ 190 Abs 4 Satz 1:** „Leidet der (die) Versicherte am 1. August 1998 an einer Krankheit, die erst auf Grund der Anlage 1 zum ASVG in der Fassung des Bundesgesetzes BGBl. I Nr. 138/1998 als Berufskrankheit gilt, oder ist er (sie) vor dem 1. August 1998 an einer solchen Krankheit gestorben, so sind an ihn (sie) oder an seine (ihre) Hinterbliebenen die Leistungen der Unfallversicherung zu erbringen, wenn der Versicherungsfall nach dem 31. Dezember 1955 eingetreten ist; die Leistungen sind frühestens ab 1. August 1998 zu erbringen, wenn der Antrag bis zum Ablauf des 31. Juli 1999 gestellt wird; wird der Antrag nach dem 31. Juli 1999 gestellt, so gebühren die Leistungen frühestens ab dem Tag der Antragstellung.“
* **§ 232 Abs 3:** „Leidet der (die) Versicherte am 1. Jänner 2013 an einer Krankheit, die erst auf Grund des Bundesgesetzes BGBl. I Nr. 123/2012 als Berufskrankheit gilt, oder ist er (sie) vor dem 1. Jänner 2013 an einer solchen Krankheit gestorben, so sind an ihn (sie) oder an seine (ihre) Hinterbliebenen die Leistungen der Unfallversicherung zu erbringen, wenn der Versicherungsfall nach dem 31. Dezember 1955 eingetreten ist; die Leistungen sind frühestens ab 1. Jänner 2013 zu erbringen, wenn der Antrag bis zum Ablauf des 31. Dezember 2014 gestellt wird; wird der Antrag nach dem 31. Dezember 2014 gestellt, so gebühren die Leistungen frühestens ab dem Tag der Antragstellung.“
* **Art 2 Abs 1 Satz 1:** „Die Bestimmungen des § 105 Abs. 2 des Beamten-Kranken- und Unfallversicherungsgesetzes in der Fassung des Art. I Z. 28 lit. b sind auf Antrag ab 1. Jänner 1979 auch auf Versicherungsfälle anzuwenden, die vor dem 1. Jänner 1979 eingetreten sind.“
* **Art 2 Abs 1 Satz 2:** „Die Leistung gebührt ab 1. Jänner 1979, wenn der Antrag bis 31. Dezember 1979 gestellt wird, sonst ab dem der Antragstellung folgenden Monatsersten.“
* **Art 2 Abs 2 Satz 1:** „Leidet ein Versicherter am 1. Jänner 1986 an einer Krankheit, die erst auf Grund des § 92 Abs. 1 des Beamten-Kranken- und Unfallversicherungsgesetzes in der Fassung des Art. I Z 7 als Berufskrankheit anerkannt wird, so sind ihm die Leistungen der Unfallversicherung zu gewähren, wenn der Versicherungsfall vor dem 1. Jänner 1986 eingetreten ist und der Antrag bis 31. Dezember 1986 gestellt wird.“
* **Art 2 Abs 4 Satz 3:** „Wird der Antrag später gestellt, gebühren die Leistungen mit dem Tag der Antragstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Abfrage beim OGH oder VwGH: Fristen von 1968 bis 2014; nicht abgefragt.

## Spannungen

**Reine Wortlautfragen**
* Wie weit die Voraussetzung eines Antrags die Berechtigung begrenzt: §§ 173 Abs 4 bis 7 und 182 Abs 3 und 4 geben den Anspruch zuerst nur bei rechtzeitigem Antrag („sind … zu gewähren, wenn … der Antrag bis … gestellt wird“), der Folgesatz gewährt bei späterem Antrag ab dem Antrag. Das Modell liest beide Sätze zusammen: der Anspruch besteht auch bei spätem Antrag, er beginnt nur später.
* § 190 Abs 4 und § 232 Abs 3 verlangen, dass die Person am Stichtag an einer solchen Krankheit leidet oder vorher daran gestorben ist; § 173 Abs 7 und die älteren Artikel nennen für den Todesfall keinen Stichtag.
* § 173 Abs 4 verlangt völlige Dienstunfähigkeit, BGBl. Nr. 534/1979 völlige Erwerbsunfähigkeit; das Modell fasst beides in die Eingabe „betroffen“ je Fall.

## Befunde

* **Spät beantragt ist nicht verloren** (`bkuvg_antrag_heute`): Die Leistung beginnt dann erst mit dem Antrag oder dem folgenden Monatsersten.

## Annahmen

* Ob die Krankheit oder der Unfall erst durch die jeweilige Novelle als Berufskrankheit oder Dienstunfall gilt, ist eine Eingabe (betroffen), die Anlage 1 zum ASVG prüft das Modell nicht.

## Nicht modelliert

* @nicht-modelliert p173/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (21. Novelle)
* @nicht-modelliert p173/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (21. Novelle)
* @nicht-modelliert p182/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (24. Novelle; Abs 2 betrifft Karenzfälle am 31. Juli 1996)
* @nicht-modelliert p182/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (24. Novelle; Abs 2 betrifft Karenzfälle am 31. Juli 1996)
* @nicht-modelliert p190/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (26. Novelle; Abs 2 und 3 betreffen die Beitragsjahre 1997 bis 1999)
* @nicht-modelliert p190/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (26. Novelle; Abs 2 und 3 betreffen die Beitragsjahre 1997 bis 1999)
* @nicht-modelliert p190/abs3: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (26. Novelle; Abs 2 und 3 betreffen die Beitragsjahre 1997 bis 1999)
* @nicht-modelliert p190/abs4/satz2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (26. Novelle; Abs 2 und 3 betreffen die Beitragsjahre 1997 bis 1999)
* @nicht-modelliert p232/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (40. Novelle)
* @nicht-modelliert p232/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (40. Novelle)
* @nicht-modelliert art2@NOR12161175/abs1: Bestimmungen gelten auch für frühere Versicherungsfälle ohne weitere Bedingung; für Anträge heute ist das die geltende Fassung
* @nicht-modelliert art2@NOR12161175/abs4: Bestimmungen gelten auch für frühere Versicherungsfälle ohne weitere Bedingung; für Anträge heute ist das die geltende Fassung
* @nicht-modelliert art2@NOR12161177/abs3: Aufkündigung privater Verträge bis 1979 und Erlöschen von Ansprüchen an die oberösterreichische Lehrerunfallfürsorge 1978; verbraucht
* @nicht-modelliert art2@NOR12161177/abs4: Aufkündigung privater Verträge bis 1979 und Erlöschen von Ansprüchen an die oberösterreichische Lehrerunfallfürsorge 1978; verbraucht
* @nicht-modelliert art2@NOR12161182/abs1: Verzugszinsen bis zu einer Verordnung nach § 59 ASVG für Beiträge vor 1981; verbraucht
* @nicht-modelliert art2@NOR12161185/abs1: Übergang zum Wochengeld, zur Kostenerstattung und zu §§ 85 und 86 in der Fassung 1981 (Versicherungsfälle bis 1981, Satzungsregel); verbraucht
* @nicht-modelliert art2@NOR12161185/abs2: Übergang zum Wochengeld, zur Kostenerstattung und zu §§ 85 und 86 in der Fassung 1981 (Versicherungsfälle bis 1981, Satzungsregel); verbraucht
* @nicht-modelliert art2@NOR12161185/abs3: Übergang zum Wochengeld, zur Kostenerstattung und zu §§ 85 und 86 in der Fassung 1981 (Versicherungsfälle bis 1981, Satzungsregel); verbraucht

Mutationsprüfung (1. Jänner 2027): Alle gültigen Mutanten sind durch die Sätze getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 166, 173, 182, 190, 232 B-KUVG und Übergangsartikel (Berufskrankheiten und Dienstunfälle nachträglich) | `bkuvg_antrag_heute`, `bkuvg_frist_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.NachtraeglicheAnerkennung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Schema: Leistungen für nachträglich anerkannte Dienstunfälle und Berufskrankheiten -/

/-- Der Beginn bei verspätetem Antrag. -/
inductive Spaet where
  /-- Ab dem Tag der Antragstellung. -/
  | antragstag
  /-- Ab dem auf die Antragstellung folgenden Monatsersten. -/
  | folgeMonatserster
  deriving DecidableEq, Repr

/-- Zeitfenster des Versicherungsfalls. -/
inductive Fenster where
  /-- Der Versicherungsfall ist nach diesem Tag eingetreten. -/
  | nachTag (d : Datum)
  /-- Der Versicherungsfall ist vor diesem Tag eingetreten. -/
  | vorTag (d : Datum)
  deriving DecidableEq, Repr

/-- Eine Regel: frühester Beginn, Antragsfrist, Fenster, Folge des verspäteten Antrags. -/
structure Nachholung where
  fruehester : Datum
  fristEnde : Datum
  fenster : Fenster
  spaet : Spaet
  deriving DecidableEq, Repr

/-- Die Fälle. Bei den Fällen mit „Tod“ sind Hinterbliebene anspruchsberechtigt. -/
inductive Regelfall where
  /-- § 173 Abs 4: Unfall, erst durch die 21. Novelle Dienstunfall; am 1. Dezember 1991 völlig dienstunfähig. -/
  | unfall1991
  /-- § 173 Abs 5: Tod durch einen solchen Unfall. -/
  | unfall1991Tod
  /-- § 173 Abs 6: Berufskrankheit nach der 50. ASVG-Novelle; am 1. Dezember 1991 krank. -/
  | krankheit1991
  /-- § 173 Abs 7: Tod durch eine solche Krankheit. -/
  | krankheit1991Tod
  /-- § 182 Abs 3: Berufskrankheit nach BGBl. Nr. 411/1996; am 1. August 1996 krank. -/
  | krankheit1996
  /-- § 182 Abs 4: Tod durch eine solche Krankheit. -/
  | krankheit1996Tod
  /-- § 190 Abs 4: Berufskrankheit nach BGBl. I Nr. 138/1998; am 1. August 1998 krank oder vorher daran gestorben. -/
  | krankheit1998
  /-- § 232 Abs 3: Berufskrankheit nach BGBl. I Nr. 123/2012; am 1. Jänner 2013 krank oder vorher daran gestorben. -/
  | krankheit2013
  /-- BGBl. Nr. 707/1976 Art 2 Abs 2 und 3: Entschädigung wie eine Berufskrankheit nach § 92 Abs 3, auch bei Tod. -/
  | einzelfall1977
  /-- BGBl. Nr. 707/1976 Art 2 Abs 5 und 6: Berufskrankheit nach der 32. ASVG-Novelle. -/
  | krankheit1977
  /-- BGBl. Nr. 685/1978 Art 2 Abs 1: § 105 Abs 2 neu auf frühere Versicherungsfälle. -/
  | waisen1979
  /-- BGBl. Nr. 685/1978 Art 2 Abs 2: Berufskrankheit nach dem Sozialrechts-Änderungsgesetz 1978. -/
  | krankheit1979
  /-- BGBl. Nr. 534/1979 Art 2 Abs 1: Unfall, erst durch § 90 Abs 2 Z 6 Dienstunfall; völlig erwerbsunfähig. -/
  | unfall1980
  /-- BGBl. Nr. 534/1979 Art 2 Abs 2: Tod durch einen solchen Unfall. -/
  | unfall1980Tod
  /-- BGBl. Nr. 589/1980 Art 2 Abs 2 und 3: Berufskrankheit nach der 35. ASVG-Novelle. -/
  | krankheit1981
  /-- BGBl. Nr. 592/1981 Art 2 Abs 4 und 5: Berufskrankheit nach der 37. ASVG-Novelle. -/
  | krankheit1982
  /-- BGBl. Nr. 115/1986 Art 2 Abs 2 und 3: Berufskrankheit nach § 92 Abs 1 in der Fassung 1986. -/
  | krankheit1986
  /-- § 166: Ereignis oder Tod vor dem 1. Juli 1967 (§ 164). -/
  | altfall
  /-- § 172 Abs 2 mit § 164: wie `altfall` für Landes- und Gemeindebedienstete. -/
  | altfallLand
  deriving DecidableEq, Repr

/-- Die Daten je Fall (§§ 164 bis 166, 172, 173, 182, 190, 232 und die Übergangsartikel).
    @key 10008215/p173/abs4/satz1
    @key 10008215/p173/abs5/satz1
    @key 10008215/p173/abs6/satz1
    @key 10008215/p173/abs7/satz1
    @key 10008215/p182/abs3/satz1
    @key 10008215/p182/abs4/satz1
    @key 10008215/p190/abs4/satz1
    @key 10008215/p232/abs3
    @key 10008215/art2@NOR12161175/abs2/satz1
    @key 10008215/art2@NOR12161175/abs3/satz1
    @key 10008215/art2@NOR12161175/abs5/satz1
    @key 10008215/art2@NOR12161175/abs6/satz1
    @key 10008215/art2@NOR12161177/abs1/satz1
    @key 10008215/art2@NOR12161177/abs2/satz1
    @key 10008215/art2@NOR12161180/abs1/satz1
    @key 10008215/art2@NOR12161180/abs2/satz1
    @key 10008215/art2@NOR12161182/abs2/satz1
    @key 10008215/art2@NOR12161182/abs3/satz1
    @key 10008215/art2@NOR12161185/abs4/satz1
    @key 10008215/art2@NOR12161185/abs5/satz1
    @key 10008215/art2@NOR12161189/abs2/satz1
    @key 10008215/art2@NOR12161189/abs3/satz1 -/
def daten : Regelfall → Nachholung
  | .unfall1991 | .unfall1991Tod => ⟨⟨1992, 1, 1⟩, ⟨1992, 12, 31⟩, .nachTag ⟨1967, 6, 30⟩, .folgeMonatserster⟩
  | .krankheit1991 | .krankheit1991Tod => ⟨⟨1991, 12, 1⟩, ⟨1992, 5, 31⟩, .nachTag ⟨1967, 6, 30⟩, .antragstag⟩
  | .krankheit1996 | .krankheit1996Tod => ⟨⟨1996, 8, 1⟩, ⟨1997, 7, 1⟩, .nachTag ⟨1967, 6, 30⟩, .antragstag⟩
  | .krankheit1998 => ⟨⟨1998, 8, 1⟩, ⟨1999, 7, 31⟩, .nachTag ⟨1955, 12, 31⟩, .antragstag⟩
  | .krankheit2013 => ⟨⟨2013, 1, 1⟩, ⟨2014, 12, 31⟩, .nachTag ⟨1955, 12, 31⟩, .antragstag⟩
  | .einzelfall1977 | .krankheit1977 => ⟨⟨1977, 1, 1⟩, ⟨1977, 12, 31⟩, .vorTag ⟨1977, 1, 1⟩, .folgeMonatserster⟩
  | .waisen1979 | .krankheit1979 => ⟨⟨1979, 1, 1⟩, ⟨1979, 12, 31⟩, .vorTag ⟨1979, 1, 1⟩, .folgeMonatserster⟩
  | .unfall1980 | .unfall1980Tod => ⟨⟨1980, 1, 1⟩, ⟨1980, 12, 31⟩, .nachTag ⟨1967, 6, 30⟩, .folgeMonatserster⟩
  | .krankheit1981 => ⟨⟨1981, 1, 1⟩, ⟨1981, 12, 31⟩, .vorTag ⟨1981, 1, 1⟩, .folgeMonatserster⟩
  | .krankheit1982 => ⟨⟨1982, 1, 1⟩, ⟨1982, 12, 31⟩, .vorTag ⟨1982, 1, 1⟩, .antragstag⟩
  | .krankheit1986 => ⟨⟨1986, 1, 1⟩, ⟨1986, 12, 31⟩, .vorTag ⟨1986, 1, 1⟩, .antragstag⟩
  | .altfall => ⟨⟨1967, 7, 1⟩, ⟨1968, 6, 30⟩, .vorTag ⟨1967, 7, 1⟩, .folgeMonatserster⟩
  | .altfallLand => ⟨⟨1967, 7, 1⟩, ⟨1970, 6, 30⟩, .vorTag ⟨1967, 7, 1⟩, .folgeMonatserster⟩

/-- Die Daten aller Fälle, ausgewiesen. -/
theorem bkuvg_daten_ausgewiesen :
    daten .unfall1991 = ⟨⟨1992, 1, 1⟩, ⟨1992, 12, 31⟩, .nachTag ⟨1967, 6, 30⟩, .folgeMonatserster⟩ ∧
    daten .unfall1991Tod = ⟨⟨1992, 1, 1⟩, ⟨1992, 12, 31⟩, .nachTag ⟨1967, 6, 30⟩, .folgeMonatserster⟩ ∧
    daten .krankheit1991 = ⟨⟨1991, 12, 1⟩, ⟨1992, 5, 31⟩, .nachTag ⟨1967, 6, 30⟩, .antragstag⟩ ∧
    daten .krankheit1991Tod = ⟨⟨1991, 12, 1⟩, ⟨1992, 5, 31⟩, .nachTag ⟨1967, 6, 30⟩, .antragstag⟩ ∧
    daten .krankheit1996 = ⟨⟨1996, 8, 1⟩, ⟨1997, 7, 1⟩, .nachTag ⟨1967, 6, 30⟩, .antragstag⟩ ∧
    daten .krankheit1996Tod = ⟨⟨1996, 8, 1⟩, ⟨1997, 7, 1⟩, .nachTag ⟨1967, 6, 30⟩, .antragstag⟩ ∧
    daten .krankheit1998 = ⟨⟨1998, 8, 1⟩, ⟨1999, 7, 31⟩, .nachTag ⟨1955, 12, 31⟩, .antragstag⟩ ∧
    daten .krankheit2013 = ⟨⟨2013, 1, 1⟩, ⟨2014, 12, 31⟩, .nachTag ⟨1955, 12, 31⟩, .antragstag⟩ ∧
    daten .einzelfall1977 = ⟨⟨1977, 1, 1⟩, ⟨1977, 12, 31⟩, .vorTag ⟨1977, 1, 1⟩, .folgeMonatserster⟩ ∧
    daten .krankheit1977 = ⟨⟨1977, 1, 1⟩, ⟨1977, 12, 31⟩, .vorTag ⟨1977, 1, 1⟩, .folgeMonatserster⟩ ∧
    daten .waisen1979 = ⟨⟨1979, 1, 1⟩, ⟨1979, 12, 31⟩, .vorTag ⟨1979, 1, 1⟩, .folgeMonatserster⟩ ∧
    daten .krankheit1979 = ⟨⟨1979, 1, 1⟩, ⟨1979, 12, 31⟩, .vorTag ⟨1979, 1, 1⟩, .folgeMonatserster⟩ ∧
    daten .unfall1980 = ⟨⟨1980, 1, 1⟩, ⟨1980, 12, 31⟩, .nachTag ⟨1967, 6, 30⟩, .folgeMonatserster⟩ ∧
    daten .unfall1980Tod = ⟨⟨1980, 1, 1⟩, ⟨1980, 12, 31⟩, .nachTag ⟨1967, 6, 30⟩, .folgeMonatserster⟩ ∧
    daten .krankheit1981 = ⟨⟨1981, 1, 1⟩, ⟨1981, 12, 31⟩, .vorTag ⟨1981, 1, 1⟩, .folgeMonatserster⟩ ∧
    daten .krankheit1982 = ⟨⟨1982, 1, 1⟩, ⟨1982, 12, 31⟩, .vorTag ⟨1982, 1, 1⟩, .antragstag⟩ ∧
    daten .krankheit1986 = ⟨⟨1986, 1, 1⟩, ⟨1986, 12, 31⟩, .vorTag ⟨1986, 1, 1⟩, .antragstag⟩ ∧
    daten .altfall = ⟨⟨1967, 7, 1⟩, ⟨1968, 6, 30⟩, .vorTag ⟨1967, 7, 1⟩, .folgeMonatserster⟩ ∧
    daten .altfallLand = ⟨⟨1967, 7, 1⟩, ⟨1970, 6, 30⟩, .vorTag ⟨1967, 7, 1⟩, .folgeMonatserster⟩ := by
  decide

/-- Liegt der Versicherungsfall im Fenster? -/
def imFenster (f : Fenster) (vf : Datum) : Bool :=
  match f with
  | .nachTag d => decide (d.toTag < vf.toTag)
  | .vorTag d => decide (vf.toTag < d.toTag)

/-- Der auf `d` folgende Monatserste (auch wenn `d` selbst ein Monatserster ist). -/
def folgeMonatserster (d : Datum) : Datum := if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- Wann die Leistung frühestens beginnt. -/
inductive Beginn where
  | fruehestens (d : Datum)
  /-- Die Voraussetzungen dieser Regel sind nicht erfüllt; ob ein anderer Weg besteht, sagt sie nicht. -/
  | nichtNachDieserRegel
  /-- Die Voraussetzungen sind offen, oder der Antrag liegt zwischen dem rechnerischen und dem verschobenen Fristende. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 164 bis 166, 172, 173 Abs 4 bis 7, 182 Abs 3 und 4, 190 Abs 4, 232 Abs 3 und die Übergangsartikel zu 1976 bis 1986: Ab wann gebühren die Leistungen der Unfallversicherung? `betroffen`: die
    Sachverhaltsbedingungen der Regel (Krankheit oder Unfall, der erst durch die jeweilige Novelle als Dienstunfall oder Berufskrankheit gilt, samt der genannten Krankheit oder Dienstunfähigkeit am
    Stichtag, bei `.altfall` der Anspruch nach § 164). Antrag bis zum Fristende: ab dem Stichtag (frühestens); später: ab dem Tag der Antragstellung oder dem folgenden Monatsersten. Für heute gestellte
    Anträge gilt also der späte Zweig. Fällt das Fristende auf einen freien Tag, ist der Tag danach bis zum nächsten Werktag `offen` (Verschiebung nach § 33 Abs 2 AVG als Lesart).
    @key 10008215/p173/abs4/satz2
    @key 10008215/p173/abs4/satz3
    @key 10008215/p173/abs5/satz2
    @key 10008215/p173/abs5/satz3
    @key 10008215/p173/abs6/satz2
    @key 10008215/p173/abs6/satz3
    @key 10008215/p173/abs7/satz2
    @key 10008215/p173/abs7/satz3
    @key 10008215/p182/abs3/satz2
    @key 10008215/p182/abs3/satz3
    @key 10008215/p182/abs4/satz2
    @key 10008215/p182/abs4/satz3
    @key 10008215/p166/t1/satz1
    @key 10008215/p166/t1/satz2
    @key 10008215/art2@NOR12161175/abs2/satz2
    @key 10008215/art2@NOR12161175/abs2/satz3
    @key 10008215/art2@NOR12161175/abs3/satz2
    @key 10008215/art2@NOR12161175/abs3/satz3
    @key 10008215/art2@NOR12161175/abs5/satz2
    @key 10008215/art2@NOR12161175/abs5/satz3
    @key 10008215/art2@NOR12161175/abs6/satz2
    @key 10008215/art2@NOR12161175/abs6/satz3
    @key 10008215/art2@NOR12161177/abs1/satz2
    @key 10008215/art2@NOR12161177/abs2/satz2
    @key 10008215/art2@NOR12161177/abs2/satz3
    @key 10008215/art2@NOR12161180/abs1/satz2
    @key 10008215/art2@NOR12161180/abs1/satz3
    @key 10008215/art2@NOR12161180/abs2/satz2
    @key 10008215/art2@NOR12161180/abs2/satz3
    @key 10008215/art2@NOR12161182/abs2/satz2
    @key 10008215/art2@NOR12161182/abs2/satz3
    @key 10008215/art2@NOR12161182/abs3/satz2
    @key 10008215/art2@NOR12161182/abs3/satz3
    @key 10008215/art2@NOR12161185/abs4/satz2
    @key 10008215/art2@NOR12161185/abs4/satz3
    @key 10008215/art2@NOR12161185/abs5/satz2
    @key 10008215/art2@NOR12161185/abs5/satz3
    @key 10008215/art2@NOR12161189/abs2/satz2
    @key 10008215/art2@NOR12161189/abs2/satz3
    @key 10008215/art2@NOR12161189/abs3/satz2
    @key 10008215/art2@NOR12161189/abs3/satz3 -/
def beginn (f : Regelfall) (versicherungsfall : Datum) (betroffen : Wertung) (antrag : Datum) : Beginn :=
  let r := daten f
  if !imFenster r.fenster versicherungsfall || betroffen == nein then .nichtNachDieserRegel
  else if betroffen == offen then .offen
  else match AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung r.fristEnde antrag with
    | .ja => .fruehestens r.fruehester
    | .offen => .offen
    | .nein => .fruehestens (match r.spaet with | .antragstag => antrag | .folgeMonatserster => folgeMonatserster antrag)

/-- Ein Antrag von heute wirkt nicht zurück: Beginn mit dem Antragstag (Berufskrankheiten 2013) bzw. dem folgenden Monatsersten (Unfall 1991). -/
theorem bkuvg_antrag_heute :
    beginn .krankheit2013 ⟨2010, 3, 4⟩ ja ⟨2027, 2, 10⟩ = .fruehestens ⟨2027, 2, 10⟩ ∧
    beginn .unfall1991 ⟨1980, 3, 4⟩ ja ⟨2027, 2, 10⟩ = .fruehestens ⟨2027, 3, 1⟩ ∧
    beginn .unfall1991 ⟨1980, 3, 4⟩ ja ⟨2027, 12, 1⟩ = .fruehestens ⟨2028, 1, 1⟩ := by decide +kernel

/-- Fristgrenzen beidseitig; 1997-07-01 ist ein Dienstag, der 31. Mai 1992 ein Sonntag. -/
theorem bkuvg_frist_grenzen :
    beginn .krankheit2013 ⟨2000, 1, 1⟩ ja ⟨2014, 12, 31⟩ = .fruehestens ⟨2013, 1, 1⟩ ∧
    beginn .krankheit2013 ⟨2000, 1, 1⟩ ja ⟨2015, 1, 1⟩ = .fruehestens ⟨2015, 1, 1⟩ ∧
    beginn .krankheit1996 ⟨1990, 1, 1⟩ ja ⟨1997, 7, 1⟩ = .fruehestens ⟨1996, 8, 1⟩ ∧
    beginn .krankheit1996 ⟨1990, 1, 1⟩ ja ⟨1997, 7, 2⟩ = .fruehestens ⟨1997, 7, 2⟩ ∧
    beginn .krankheit1991 ⟨1990, 1, 1⟩ ja ⟨1992, 5, 31⟩ = .fruehestens ⟨1991, 12, 1⟩ ∧
    beginn .krankheit1991 ⟨1990, 1, 1⟩ ja ⟨1992, 6, 1⟩ = .offen ∧
    beginn .krankheit1991 ⟨1990, 1, 1⟩ ja ⟨1992, 6, 2⟩ = .fruehestens ⟨1992, 6, 2⟩ ∧
    beginn .krankheit1998 ⟨1956, 1, 1⟩ ja ⟨1998, 9, 1⟩ = .fruehestens ⟨1998, 8, 1⟩ ∧
    beginn .altfall ⟨1966, 1, 1⟩ ja ⟨1967, 8, 1⟩ = .fruehestens ⟨1967, 7, 1⟩ ∧
    beginn .altfall ⟨1966, 1, 1⟩ ja ⟨1968, 7, 2⟩ = .fruehestens ⟨1968, 8, 1⟩ := by decide +kernel

/-- Fenster beidseitig; ohne die Sachverhaltsbedingung hilft die Regel nicht. -/
theorem bkuvg_fenster_grenzen :
    beginn .krankheit2013 ⟨1955, 12, 31⟩ ja ⟨2013, 5, 1⟩ = .nichtNachDieserRegel ∧
    beginn .krankheit2013 ⟨1956, 1, 1⟩ ja ⟨2013, 5, 1⟩ = .fruehestens ⟨2013, 1, 1⟩ ∧
    beginn .unfall1991Tod ⟨1967, 6, 30⟩ ja ⟨1992, 5, 1⟩ = .nichtNachDieserRegel ∧
    beginn .unfall1991Tod ⟨1967, 7, 1⟩ ja ⟨1992, 5, 1⟩ = .fruehestens ⟨1992, 1, 1⟩ ∧
    beginn .krankheit1977 ⟨1976, 12, 31⟩ ja ⟨1977, 3, 1⟩ = .fruehestens ⟨1977, 1, 1⟩ ∧
    beginn .krankheit1977 ⟨1977, 1, 1⟩ ja ⟨1977, 3, 1⟩ = .nichtNachDieserRegel ∧
    beginn .waisen1979 ⟨1978, 12, 31⟩ ja ⟨1980, 2, 5⟩ = .fruehestens ⟨1980, 3, 1⟩ ∧
    beginn .krankheit2013 ⟨2000, 1, 1⟩ nein ⟨2013, 5, 1⟩ = .nichtNachDieserRegel ∧
    beginn .krankheit2013 ⟨2000, 1, 1⟩ offen ⟨2013, 5, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.BKUVG.NachtraeglicheAnerkennung
