import AustrianLawLean.Grundlagen.Datum

/-!
# Wer die Gerichtsgebühr schuldet (Art. 1 §§ 7, 11, 20, 23, 27 und 28 GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 7 (`NOR40279820`), Art. 1 § 11 (`NOR12033547`), Art. 1 § 20 (`NOR12033556`), Art. 1 § 23 (`NOR40237157`), Art. 1 § 27 (`NOR12033563`), Art. 1 § 28 (`NOR40254324`). Übergang zu § 7: Art. VI Z 78 und 85 (Z 1a ab 1. Oktober 2026). § 7 bis 30. September 2026: `NOR40248541`.

Zitate:
* **Art. 1 § 7 GGG:**
  * Art 1 § 7 Abs 1 Satz 1: „Zahlungspflichtig sind, soweit für die einzelnen Verfahrensarten nicht besondere Bestimmungen bestehen:“
  * Art 1 § 7 Abs 1 Z 1: „bei zivilgerichtlichen Verfahren und Exekutionsverfahren der Antragsteller (Kläger, Rechtsmittelwerber, betreibender Gläubiger); bei prätorischen Vergleichen (§ 433 ZPO), Mediationsvergleichen, Vergleichen nach dem Alternative-Streitbeilegung-Gesetz (§ 433a ZPO) und Vereinbarungen nach § 55a Abs. 2 EheG jedoch beide vertragschließenden Parteien ohne Rücksicht auf entgegenstehende Abreden; bei sonstigen Vergleichen über Ansprüche, die im außerstreitigen Verfahren geltend zu machen sind, welche aber in einem anderen außerstreitigen oder streitigen Verfahren verglichen werden, jene Person, die die Entscheidungs-, Verfahrens-, Eingaben- oder Vergleichsgebühren zu tragen gehabt hätte, wären die Ansprüche in jenem außerstreitigen Verfahren geltend gemacht worden, das zur Durchsetzung dieser Ansprüche vorgesehen ist; in sozialgerichtlichen Verfahren (TP 1 Z II) entsprechend der Kostentragungsregel des § 77 Abs. 1 ASGG die Versicherungsträger mit Ausnahme der Träger der Sozialversicherung;“
  * Art 1 § 7 Abs 1 Z 1a: „für die Gebühr nach Tarifpost 1 Anmerkung 9 dritter Satz der Gegner der gefährdeten Partei, wenn die einstweilige Verfügung erlassen wurde; wenn keine einstweilige Verfügung erlassen wurde, entfällt eine Gebührenpflicht; für die Gebühren nach Tarifpost 2 Anmerkung 6 dritter Satz und Tarifpost 3 Anmerkung 6 dritter Satz die Rechtsmittel erhebende Partei, wenn ihr Rechtsmittel oder zumindest eines ihrer Rechtsmittel auch nur zum Teil erfolglos geblieben sind; ist sie hingegen mit ihrem Begehren zur Gänze durchgedrungen, entfällt eine Gebührenpflicht;“
  * Art 1 § 7 Abs 1 Z 1b: „bei sonstigen Rechtsmittelverfahren (Anmerkung 1a zur Tarifpost 2 und Tarifpost 3, Tarifpost 5 Z II und III, Tarifpost 6 Z II und III, Tarifpost 12a, Tarifpost 13 lit. d und Tarifpost 13a) der Rechtsmittelwerber;“
  * Art 1 § 7 Abs 1 Z 2: „bei Eingaben und den die Eingaben vertretenden Protokollen die einschreitende Partei;“
  * Art 1 § 7 Abs 1 Z 3: „bei Kopien oder Ausdrucken, Auszügen, Amtsbestätigungen, Registerauskünften und Apostillen derjenige, der diese bestellt, veranlasst beziehungsweise selbst herstellt oder in dessen Interesse die Ausstellung erfolgt;“
  * Art 1 § 7 Abs 1 Z 3a: „bei unmittelbaren elektronischen Abfragen die abfragende Person, ansonsten die mit dem Zugang beauftragten Übermittlungs- oder Verrechnungsstellen, die über Auftrag der Endnutzer Abfragen durchführen;“
  * Art 1 § 7 Abs 1 Z 4: „bei anderen Amtshandlungen derjenige, der die Amtshandlung veranlaßt hat oder in dessen Interesse sie stattfindet;“
  * Art 1 § 7 Abs 1 Z 5: „bei Bekanntmachung der freiwilligen Feilbietung in der Ediktsdatei (TP 14 Z 6) jener Notar, der die Bekanntmachung vornimmt;“
  * Art 1 § 7 Abs 1 Z 6: „bei Veröffentlichungen von Rechtsträgern in der Ediktsdatei (TP 14 Z 12) der Rechtsträger sowie die vertretungsbefugten Organe.“
  * Art 1 § 7 Abs 2: „Die Vertreter der Parteien sowie die sonstigen am Verfahren Beteiligten haften für die Gerichtsgebühren nicht, sofern nichts anderes gesetzlich festgelegt ist.“
  * Art 1 § 7 Abs 3: „Schreitet ein Bevollmächtigter nach § 38 ZPO ein und wird die Vollmacht nicht fristgerecht nachgewiesen, so ist zur Zahlung der Gebühr der Einschreitende verpflichtet.“
  * Art 1 § 7 Abs 4: „Trifft die Verpflichtung zur Entrichtung desselben Gebührenbetrages zwei oder mehrere Personen, so sind sie zur ungeteilten Hand zahlungspflichtig.“
* **Art. 1 § 11 GGG:**
  * Art 1 § 11: „Genießt der Privatankläger persönliche Gebührenfreiheit, so ist der Beschuldigte zahlungspflichtig, falls ihm diese Befreiung nicht zusteht und soweit er zum Ersatz der Kosten des Strafverfahrens verpflichtet ist.“
* **Art. 1 § 20 GGG:**
  * Art 1 § 20 Satz 1: „In den Fällen des § 70 ZPO sowie bei persönlicher Gebührenfreiheit aus anderen Gründen (§ 10) ist der Gegner zur Zahlung der Gerichtsgebühren, die die gebührenbefreite Partei zu entrichten gehabt hätte, verpflichtet, soweit ihm die Kosten des Rechtsstreites auferlegt sind oder soweit er die Kosten durch Vergleich übernommen hat.“
  * Art 1 § 20 Satz 2: „Im Zweifel ist die Hälfte der Gebühr einzuheben.“
* **Art. 1 § 23 GGG:**
  * Art 1 § 23: „Für die Pauschalgebühr nach Tarifpost 6 Z I für Reorganisations- und Restrukturierungsverfahren erster Instanz ist der Antragsteller zahlungspflichtig.“
* **Art. 1 § 27 GGG:**
  * Art 1 § 27: „Zahlungspflichtig sind der Antragsteller sowie jede Person, deren Unterschrift beglaubigt oder deren Erklärung beurkundet wird.“
* **Art. 1 § 28 GGG:**
  * Art 1 § 28 Satz 1: „Zahlungspflichtig sind:“
  * Art 1 § 28 Z 1: „bei Verfahren über die Abgeltung der Mitwirkung eines Ehegatten im Erwerb des anderen (§ 98 ABGB) derjenige, dem die Zahlung eines Abgeltungsbetrages auferlegt wird, wird der Antrag aber zur Gänze abgewiesen, der Antragsteller;“
  * Art 1 § 28 Z 2: „bei Verfahren über die Aufteilung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse (§§ 81 bis 98 Ehegesetz) beide Ehegatten;“
  * Art 1 § 28 Z 3: „bei Einspruch des Gläubigers gegen die Vornahme eines Tausches von Grundstücken der Gläubiger und die Eigentümer der Liegenschaften;“
  * Art 1 § 28 Z 4: „im Verfahren zur Überprüfung des Umtauschverhältnisses oder der Barabfindung nach dem AktG oder dem EU-UmgrG die übernehmende Gesellschaft, im Verfahren zur Überprüfung der Barabfindung nach § 6 GesAusG der Hauptgesellschafter;“
  * Art 1 § 28 Z 5: „bei Ermittlung der Entschädigung in Enteignungs- und enteignungsähnlichen Fällen derjenige, zu dessen Gunsten die Enteignung oder der enteignungsähnliche Vorgang stattfindet;“
  * Art 1 § 28 Z 6: „bei den in § 117 Abs. 4 bis 6 WRG 1959 geregelten Verfahren über den Kostenersatz nach § 31 Abs. 3 und 4 oder § 138 Abs. 3 und 4 WRG 1959 der Bund;“
  * Art 1 § 28 Z 7: „bei Verfahren nach dem Privatstiftungsgesetz der Antragsteller, bei amtswegig eingeleiteten Verfahren derjenige, der die Amtshandlung veranlasst hat oder in dessen Interesse sie stattfindet;“
  * Art 1 § 28 Z 9: „bei Bestellung eines Kinderbeistands nach § 104a AußStrG jede Partei; den Minderjährigen trifft jedoch keine Gebührenpflicht;“
  * Art 1 § 28 Z 10: „bei Beauftragung der Familiengerichtshilfe nach § 106b AußStrG jede Partei; den Minderjährigen trifft jedoch keine Gebührenpflicht;“
  * Art 1 § 28 Z 11: „in allen übrigen Fällen die Antragsteller.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS (VwGH, Rechtssätze mit „GGG §“ und Paragraphennummer, höchstens 50 Treffer angezeigt; Justiz ebenso; VfGH nur gezählt, BVwG nicht abgefragt). Treffer: § 7 47, § 20 19 (VwGH).
* **VwGH Ro 2014/16/0040** (ECLI:AT:VWGH:2015:RO2014160040.J02): bei Vergleich ist nur das übernommene Verhältnis maßgebend; die Zweifelsregel gilt, wenn sich das Verhältnis nicht feststellen lässt. Ergangen ist sie zum Vergleich; dass dasselbe für auferlegte Kosten gilt, ist hier eine **Analogie**.
* **VwGH 2012/16/0136**: Ohne Abspruch über die Kosten und ohne Übernahme ist § 20 nicht anzuwenden.
* **OGH RS0134620** (ECLI:AT:OGH0002:2022:RS0134620): »Da nach der neueren Rechtsprechung des Verwaltungsgerichtshofs (Ra 2016/16/0095) auch der Nebenintervenient für sein Rechtsmittel eine Pauschalgebühr zu entrichten hat, gebührt dem Nebenintervenient bei Obsiegen der Hauptpartei im Rechtsmittelverfahren Barauslagenersatz für die von ihm zu entrichtende Pauschalgebühr.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 7 Abs 1 gilt nur, „soweit … nicht besondere Bestimmungen bestehen“; § 25 (Eintragung), § 26b (Abfragen), §§ 23, 27, 28 sind solche besonderen Bestimmungen.

## Befunde

* **Wer als Anwalt ohne rechtzeitig nachgewiesene Vollmacht auftritt, zahlt selbst**, sonst haften Vertreter nicht (`ggg7_haftung`).
* **Ist die andere Seite befreit, zahlt der Gegner, soweit ihm die Kosten auferlegt sind**, im Zweifel die Hälfte (`ggg20_gegner`).

**Annahmen:** Ob eine Befreiung besteht, das Verhältnis der Kosten und der Stand des Vollmachtsnachweises sind Eingaben. Beträge in Cent; nicht teilbare Anteile bleiben offen.

## Nicht modelliert

* § 7 Abs 1 Z 1 Mediation nur als Vergleich beider Seiten; die Frage, wer die Gebühr im Vergleich sonst trüge.
* § 28 Z 8 ist aufgehoben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 11, 20, 23, 27, 28 GGG | `ggg7_faelle`, `ggg20_zweifel_erst_ohne_verhaeltnis`

namespace AustrianLawLean.GGG.Zahlungspflicht

open AustrianLawLean.Grundlagen (Datum)

/-- § 7 Abs 1 idF BGBl. I Nr. 186/2022 (1. Dezember 2022); die Z 1a ist seit dem 1. Oktober 2026 dazugekommen. -/
def lesestand7 : Datum := ⟨2022, 12, 1⟩
def z1aAb : Datum := ⟨2026, 10, 1⟩
def lesestand28 : Datum := ⟨2023, 8, 1⟩

/-- Wer zahlt. -/
inductive Rolle where
  | antragsteller
  | rechtsmittelwerber
  | beideVertragsparteien
  | derSonstDieGebuehrTraege
  | versicherungstraeger
  | gegnerDerGefaehrdetenPartei
  | rechtsmittelPartei
  | einschreitendePartei
  | besteller
  | veranlasser
  | hersteller
  | interessent
  | abfragendePerson
  | uebermittlungsstelle
  | notar
  | rechtstraeger
  | vertretungsbefugteOrgane
  deriving DecidableEq, Repr

/-- Der Erfolg eines Rechtsmittels (Z 1a, zweiter Teil). -/
inductive Rechtsmittelerfolg where
  | ganzErfolglos
  | teilweise
  | zurGaenzeDurchgedrungen
  deriving DecidableEq, Repr

/-- Die Fälle des § 7 Abs 1. -/
inductive Fall7 where
  /-- Z 1: Zivil- und Exekutionsverfahren. -/
  | zivilOderExekution
  /-- Z 1: prätorischer Vergleich, Mediationsvergleich, ASB-Vergleich, Vereinbarung nach § 55a Abs 2 EheG. -/
  | vergleichBeiderSeiten
  /-- Z 1: sonstiger Vergleich über außerstreitige Ansprüche in einem anderen Verfahren. -/
  | sonstigerVergleich
  /-- Z 1: sozialgerichtliches Verfahren (TP 1 Z II); der Versicherungsträger zahlt nicht, wenn er ein Träger der
      Sozialversicherung ist. -/
  | sozialgerichtlich (traegerDerSozialversicherung : Bool)
  /-- Z 1a: einstweilige Verfügung nach TP 1 Anmerkung 9 dritter Satz. -/
  | verfuegungAnm9 (erlassen : Bool)
  /-- Z 1a: Rechtsmittel nach TP 2 und 3 Anmerkung 6 dritter Satz. -/
  | rechtsmittelAnm6 (erfolg : Rechtsmittelerfolg)
  /-- Z 1b: sonstige Rechtsmittelverfahren. -/
  | sonstigesRechtsmittel
  /-- Z 2: Eingaben und vertretende Protokolle. -/
  | eingabe
  /-- Z 3: Kopien, Auszüge, Amtsbestätigungen, Registerauskünfte, Apostillen. -/
  | kopie
  /-- Z 3a: elektronische Abfrage, `unmittelbar` oder über eine beauftragte Stelle. -/
  | abfrage (unmittelbar : Bool)
  /-- Z 4: andere Amtshandlungen. -/
  | amtshandlung
  /-- Z 5: Feilbietung in der Ediktsdatei (TP 14 Z 6). -/
  | feilbietung
  /-- Z 6: Veröffentlichung von Rechtsträgern (TP 14 Z 12). -/
  | veroeffentlichung
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Wer die Gebühr schuldet, „soweit für die einzelnen Verfahrensarten nicht besondere Bestimmungen bestehen“. Die
    Liste nennt die Rollen; bei mehreren haftet jeder (Abs 4). `some []`: keine Gebührenpflicht (Z 1a). `none`: vor der
    gelesenen Fassung (Z 1a: vor dem 1. Oktober 2026) und im sozialgerichtlichen Verfahren bei einem Träger der
    Sozialversicherung, den Z 1 ausnimmt, ohne für ihn jemand anderen zu nennen.
    @key 10002667/art1p7/abs1/satz1
    @key 10002667/art1p7/abs1/z1
    @key 10002667/art1p7/abs1/z1a
    @key 10002667/art1p7/abs1/z1b
    @key 10002667/art1p7/abs1/z2
    @key 10002667/art1p7/abs1/z3
    @key 10002667/art1p7/abs1/z3a
    @key 10002667/art1p7/abs1/z4
    @key 10002667/art1p7/abs1/z5
    @key 10002667/art1p7/abs1/z6 -/
def schuldner7 (f : Fall7) (tag : Datum) : Option (List Rolle) :=
  if Datum.lt tag lesestand7 then none
  else match f with
    | .zivilOderExekution => some [.antragsteller]
    | .vergleichBeiderSeiten => some [.beideVertragsparteien]
    | .sonstigerVergleich => some [.derSonstDieGebuehrTraege]
    | .sozialgerichtlich sv => if sv then none else some [.versicherungstraeger]
    | .verfuegungAnm9 erlassen =>
      if Datum.lt tag z1aAb then none else some (if erlassen then [.gegnerDerGefaehrdetenPartei] else [])
    | .rechtsmittelAnm6 erfolg =>
      if Datum.lt tag z1aAb then none
      else some (if erfolg = .zurGaenzeDurchgedrungen then [] else [.rechtsmittelPartei])
    | .sonstigesRechtsmittel => some [.rechtsmittelwerber]
    | .eingabe => some [.einschreitendePartei]
    | .kopie => some [.besteller, .veranlasser, .hersteller, .interessent]
    | .abfrage unmittelbar => some (if unmittelbar then [.abfragendePerson] else [.uebermittlungsstelle])
    | .amtshandlung => some [.veranlasser, .interessent]
    | .feilbietung => some [.notar]
    | .veroeffentlichung => some [.rechtstraeger, .vertretungsbefugteOrgane]

/-- § 7 Abs 2: Vertreter und sonstige Beteiligte haften nicht, „sofern nichts anderes gesetzlich festgelegt ist“; ist etwas anderes
    festgelegt, entscheidet jenes Gesetz (`none`).
    @key 10002667/art1p7/abs2 -/
def vertreterHaftet (andersGesetzlichFestgelegt : Bool) : Option Bool :=
  if andersGesetzlichFestgelegt then none else some false

/-- Stand des Nachweises der Vollmacht. -/
inductive Vollmacht where
  | rechtzeitigNachgewiesen
  | fristLaeuft
  | nichtFristgerechtNachgewiesen
  deriving DecidableEq, Repr

/-- § 7 Abs 3: Schreitet ein Bevollmächtigter nach § 38 ZPO ein und weist er die Vollmacht nicht fristgerecht nach, schuldet er
    selbst. Solange die Frist läuft, ist nichts versäumt (`none`); mit Nachweis sagt der Absatz nichts.
    @key 10002667/art1p7/abs3 -/
def einschreitenderZahlt (nach38ZPO : Bool) (v : Vollmacht) : Option Bool :=
  if !nach38ZPO then none
  else match v with
    | .nichtFristgerechtNachgewiesen => some true
    | .fristLaeuft => none
    | .rechtzeitigNachgewiesen => none

/-- § 7 Abs 4: Trifft die Verpflichtung für denselben Betrag zwei oder mehrere, haften sie zur ungeteilten Hand: jeder
    schuldet den ganzen Betrag. `none` bei weniger als zwei.
    @key 10002667/art1p7/abs4 -/
def ungeteilteHandBetrag (personen betrag : Nat) : Option Nat :=
  if 2 ≤ personen then some betrag else none

/-! ## § 11: Privatankläger mit Gebührenfreiheit -/

/-- § 11: Der Beschuldigte zahlt, falls ihm die Befreiung nicht zusteht und soweit er zum Kostenersatz verpflichtet ist
    (Anteil `zaehler/nenner` der Kosten). Ohne Gebührenfreiheit des Privatanklägers sagt der Paragraph nichts (`none`). Geht der
    Anteil nicht auf, ist die Rundung nicht geregelt (`none`).
    @key 10002667/art1p11/t1 -/
def beschuldigterSchuldet (privatanklaegerFrei beschuldigterFrei : Bool) (gebuehr zaehler nenner : Nat) : Option Nat :=
  if !privatanklaegerFrei then none
  else if beschuldigterFrei then some 0
  else if nenner = 0 ∨ nenner < zaehler then none
  else if gebuehr * zaehler % nenner = 0 then some (gebuehr * zaehler / nenner) else none

/-! ## § 20: Gegner der befreiten Partei -/

/-- Die Kostenlage am Ende des Verfahrens. Anteile: `zaehler/nenner`. -/
inductive Kostenlage where
  /-- Dem Gegner sind Kosten auferlegt, in diesem Verhältnis. -/
  | auferlegt (zaehler nenner : Nat)
  /-- Der Gegner hat die Kosten durch Vergleich übernommen, in diesem Verhältnis. -/
  | vergleich (zaehler nenner : Nat)
  /-- Auferlegt oder übernommen, das Verhältnis ist nicht feststellbar: „Im Zweifel“. -/
  | verhaeltnisNichtFeststellbar
  /-- Weder auferlegt noch durch Vergleich übernommen. -/
  | keines
  deriving DecidableEq, Repr

/-- § 20: Was der Gegner von der Gebühr zahlt, die die befreite Partei zu entrichten gehabt hätte. Satz 2 (Hälfte) greift erst,
    wenn das Verhältnis nicht feststellbar ist (VwGH Ro 2014/16/0040). Ohne Kostenlast nicht geregelt (`none`); auch bei
    nicht aufgehender Teilung `none`.
    @key 10002667/art1p20/t1/satz1
    @key 10002667/art1p20/t1/satz2 -/
def gegnerSchuldet (befreiteNachParagraph70ZPOoder10 : Bool) (gebuehr : Nat) (k : Kostenlage) : Option Nat :=
  if !befreiteNachParagraph70ZPOoder10 then none
  else match k with
    | .auferlegt z n | .vergleich z n =>
      if n = 0 ∨ n < z then none else if gebuehr * z % n = 0 then some (gebuehr * z / n) else none
    | .verhaeltnisNichtFeststellbar => if gebuehr % 2 = 0 then some (gebuehr / 2) else none
    | .keines => none

/-! ## §§ 23, 27 und 28 -/

/-- § 23: Für die Gebühr nach TP 6 Z I für Reorganisations- und Restrukturierungsverfahren erster Instanz zahlt der Antragsteller.
    Vor dem 17. Juli 2021 nicht gelesen.
    @key 10002667/art1p23/t1 -/
def schuldnerReorganisation (tag : Datum) : Option (List Rolle) :=
  if Datum.lt tag ⟨2021, 7, 17⟩ then none else some [.antragsteller]

/-- § 27: Bei Beglaubigung und Beurkundung zahlt der Antragsteller und jede Person, deren Unterschrift beglaubigt oder deren
    Erklärung beurkundet wird; sonst ist es nicht geregelt.
    @key 10002667/art1p27/t1 -/
def schuldetBeglaubigung (antragsteller unterschriftBeglaubigt erklaerungBeurkundet : Bool) : Option Bool :=
  if antragsteller || unterschriftBeglaubigt || erklaerungBeurkundet then some true else none

inductive Verfahren28 where
  | abgeltung98ABGB (antragZurGaenzeAbgewiesen : Bool)
  | aufteilung
  | grundstueckstauschEinspruch
  | umtauschAktGoderEUUmgrG
  | barabfindungGesAusG
  | entschaedigungEnteignung
  | wasserrechtKostenersatz
  | privatstiftung (amtswegig : Bool)
  | kinderbeistand
  | familiengerichtshilfe
  | uebrige
  deriving DecidableEq, Repr

inductive Rolle28 where
  | dessenZahlungAuferlegt
  | antragsteller
  | beideEhegatten
  | glaeubigerUndEigentuemer
  | uebernehmendeGesellschaft
  | hauptgesellschafter
  | enteignungsbeguenstigter
  | bund
  | veranlasserOderInteressent
  | jedePartei
  deriving DecidableEq, Repr

/-- § 28: Wer in den sonstigen außerstreitigen Geschäften zahlt. Vor dem 1. August 2023 nicht gelesen.
    @key 10002667/art1p28/t1/satz1
    @key 10002667/art1p28/z1
    @key 10002667/art1p28/z2
    @key 10002667/art1p28/z3
    @key 10002667/art1p28/z4
    @key 10002667/art1p28/z5
    @key 10002667/art1p28/z6
    @key 10002667/art1p28/z7
    @key 10002667/art1p28/z9
    @key 10002667/art1p28/z10
    @key 10002667/art1p28/z11 -/
def schuldner28 (v : Verfahren28) (tag : Datum) : Option (List Rolle28) :=
  if Datum.lt tag lesestand28 then none
  else some (match v with
    | .abgeltung98ABGB abgewiesen => if abgewiesen then [.antragsteller] else [.dessenZahlungAuferlegt]
    | .aufteilung => [.beideEhegatten]
    | .grundstueckstauschEinspruch => [.glaeubigerUndEigentuemer]
    | .umtauschAktGoderEUUmgrG => [.uebernehmendeGesellschaft]
    | .barabfindungGesAusG => [.hauptgesellschafter]
    | .entschaedigungEnteignung => [.enteignungsbeguenstigter]
    | .wasserrechtKostenersatz => [.bund]
    | .privatstiftung amtswegig => if amtswegig then [.veranlasserOderInteressent] else [.antragsteller]
    | .kinderbeistand => [.jedePartei]
    | .familiengerichtshilfe => [.jedePartei]
    | .uebrige => [.antragsteller])

/-- § 28 Z 9 und 10: Den Minderjährigen trifft keine Gebührenpflicht. -/
def minderjaehrigerSchuldet (v : Verfahren28) (minderjaehrig : Bool) : Option Bool :=
  match v with
  | .kinderbeistand | .familiengerichtshilfe => if minderjaehrig then some false else some true
  | _ => none

/-! ## Sätze -/

/-- Die Fälle des § 7 Abs 1 an den Grenztagen; die Z 1a erst ab dem 1. Oktober 2026. -/
theorem ggg7_faelle :
    schuldner7 .zivilOderExekution ⟨2026, 1, 2⟩ = some [.antragsteller] ∧
      schuldner7 .zivilOderExekution ⟨2022, 11, 30⟩ = none ∧
      schuldner7 (.verfuegungAnm9 true) ⟨2026, 9, 30⟩ = none ∧
      schuldner7 (.verfuegungAnm9 true) ⟨2026, 10, 1⟩ = some [.gegnerDerGefaehrdetenPartei] ∧
      schuldner7 (.verfuegungAnm9 false) ⟨2026, 10, 1⟩ = some [] ∧
      schuldner7 (.rechtsmittelAnm6 .teilweise) ⟨2026, 10, 1⟩ = some [.rechtsmittelPartei] ∧
      schuldner7 (.rechtsmittelAnm6 .ganzErfolglos) ⟨2026, 10, 1⟩ = some [.rechtsmittelPartei] ∧
      schuldner7 (.rechtsmittelAnm6 .zurGaenzeDurchgedrungen) ⟨2026, 10, 1⟩ = some [] ∧
      schuldner7 (.rechtsmittelAnm6 .teilweise) ⟨2026, 9, 30⟩ = none ∧
      schuldner7 (.abfrage false) ⟨2026, 1, 2⟩ = some [.uebermittlungsstelle] ∧
      schuldner7 (.abfrage true) ⟨2026, 1, 2⟩ = some [.abfragendePerson] ∧
      schuldner7 (.sozialgerichtlich true) ⟨2026, 1, 2⟩ = none ∧
      schuldner7 (.sozialgerichtlich false) ⟨2026, 1, 2⟩ = some [.versicherungstraeger] := by decide

theorem ggg7_haftung :
    vertreterHaftet false = some false ∧ vertreterHaftet true = none ∧
      einschreitenderZahlt true .nichtFristgerechtNachgewiesen = some true ∧ einschreitenderZahlt true .fristLaeuft = none ∧
      einschreitenderZahlt true .rechtzeitigNachgewiesen = none ∧ einschreitenderZahlt false .nichtFristgerechtNachgewiesen = none ∧
      ungeteilteHandBetrag 2 10400 = some 10400 ∧ ungeteilteHandBetrag 1 10400 = none := by decide

theorem ggg11_privatanklaeger :
    beschuldigterSchuldet true false 10000 1 1 = some 10000 ∧ beschuldigterSchuldet true false 10000 1 4 = some 2500 ∧
      beschuldigterSchuldet true false 10001 1 2 = none ∧ beschuldigterSchuldet true true 10000 1 1 = some 0 ∧
      beschuldigterSchuldet false false 10000 1 1 = none ∧ beschuldigterSchuldet true false 10000 2 1 = none := by decide

theorem ggg20_gegner :
    gegnerSchuldet true 40000 (.auferlegt 3 4) = some 30000 ∧ gegnerSchuldet true 40000 (.vergleich 1 4) = some 10000 ∧
      gegnerSchuldet true 40000 .verhaeltnisNichtFeststellbar = some 20000 ∧ gegnerSchuldet true 40000 .keines = none ∧
      gegnerSchuldet false 40000 (.auferlegt 1 1) = none ∧ gegnerSchuldet true 40001 .verhaeltnisNichtFeststellbar = none ∧
      gegnerSchuldet true 10001 (.auferlegt 1 2) = none ∧ gegnerSchuldet true 100 (.vergleich 2 1) = none := by decide

/-- Satz 1 vor Satz 2: Mit feststellbarem Verhältnis zählt es, auch wenn es nicht die Hälfte ist. -/
theorem ggg20_zweifel_erst_ohne_verhaeltnis :
    gegnerSchuldet true 40000 (.auferlegt 1 4) ≠ gegnerSchuldet true 40000 .verhaeltnisNichtFeststellbar := by decide

theorem ggg23_27_28 :
    schuldnerReorganisation ⟨2021, 7, 16⟩ = none ∧ schuldnerReorganisation ⟨2021, 7, 17⟩ = some [.antragsteller] ∧
      schuldetBeglaubigung false true false = some true ∧ schuldetBeglaubigung false false true = some true ∧
      schuldetBeglaubigung true false false = some true ∧ schuldetBeglaubigung false false false = none ∧
      schuldner28 (.abgeltung98ABGB true) ⟨2026, 1, 2⟩ = some [.antragsteller] ∧
      schuldner28 (.abgeltung98ABGB false) ⟨2026, 1, 2⟩ = some [.dessenZahlungAuferlegt] ∧
      schuldner28 .aufteilung ⟨2023, 7, 31⟩ = none ∧ schuldner28 .aufteilung ⟨2023, 8, 1⟩ = some [.beideEhegatten] ∧
      schuldner28 (.privatstiftung true) ⟨2026, 1, 2⟩ = some [.veranlasserOderInteressent] ∧
      schuldner28 .wasserrechtKostenersatz ⟨2026, 1, 2⟩ = some [.bund] ∧
      schuldner28 .uebrige ⟨2026, 1, 2⟩ = some [.antragsteller] ∧
      minderjaehrigerSchuldet .kinderbeistand true = some false ∧ minderjaehrigerSchuldet .familiengerichtshilfe false = some true ∧
      minderjaehrigerSchuldet .uebrige true = none := by decide

/-- Alle Rollen des § 7 Abs 1 am ersten Tag der gelesenen Fassung. -/
theorem ggg7_rollen :
    schuldner7 .zivilOderExekution ⟨2022, 12, 1⟩ = some [.antragsteller] ∧
      schuldner7 .vergleichBeiderSeiten ⟨2022, 12, 1⟩ = some [.beideVertragsparteien] ∧
      schuldner7 .sonstigerVergleich ⟨2022, 12, 1⟩ = some [.derSonstDieGebuehrTraege] ∧
      schuldner7 (.sozialgerichtlich false) ⟨2022, 12, 1⟩ = some [.versicherungstraeger] ∧
      schuldner7 .sonstigesRechtsmittel ⟨2022, 12, 1⟩ = some [.rechtsmittelwerber] ∧
      schuldner7 .eingabe ⟨2022, 12, 1⟩ = some [.einschreitendePartei] ∧
      schuldner7 .kopie ⟨2022, 12, 1⟩ = some [.besteller, .veranlasser, .hersteller, .interessent] ∧
      schuldner7 .amtshandlung ⟨2022, 12, 1⟩ = some [.veranlasser, .interessent] ∧
      schuldner7 .feilbietung ⟨2022, 12, 1⟩ = some [.notar] ∧
      schuldner7 .veroeffentlichung ⟨2022, 12, 1⟩ = some [.rechtstraeger, .vertretungsbefugteOrgane] := by decide

theorem ggg28_rollen :
    schuldner28 .grundstueckstauschEinspruch ⟨2026, 1, 2⟩ = some [.glaeubigerUndEigentuemer] ∧
      schuldner28 .umtauschAktGoderEUUmgrG ⟨2026, 1, 2⟩ = some [.uebernehmendeGesellschaft] ∧
      schuldner28 .barabfindungGesAusG ⟨2026, 1, 2⟩ = some [.hauptgesellschafter] ∧
      schuldner28 .entschaedigungEnteignung ⟨2026, 1, 2⟩ = some [.enteignungsbeguenstigter] ∧
      schuldner28 .kinderbeistand ⟨2026, 1, 2⟩ = some [.jedePartei] ∧
      schuldner28 .familiengerichtshilfe ⟨2026, 1, 2⟩ = some [.jedePartei] := by decide

/-- Volle Kostenlast und Anteile, die nicht die Hälfte sind. -/
theorem ggg11_20_anteile :
    beschuldigterSchuldet true false 1000 3 4 = some 750 ∧ gegnerSchuldet true 40000 (.auferlegt 1 1) = some 40000 := by decide

end AustrianLawLean.GGG.Zahlungspflicht
