import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Krankenanstaltengesetz 1997: Errichtungs- und Betriebsbewilligung, Haftpflichtversicherung, Zurücknahme (§§ 5, 6, 27a, 98 Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 10000568): § 4 (`LOO40025674`, seit 1. Jänner 2024), § 5 (`LOO40025675`, seit 1. Jänner 2024), § 6 (`LOO40018301`, seit 29. Dezember 2017), § 27a (`LOO40011351`,
seit 5. August 2011), § 98 (`LOO40018311`, seit 29. Dezember 2017). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 5 Abs 1a Satz 2:** „Bis zum Feststehen des Ergebnisses eines allfälligen Vertragsvergabeverfahrens der Sozialversicherung über das verfahrensgegenständliche Leistungsspektrum ist das Verfahren zur Erteilung der Errichtungsbewilligung zu unterbrechen.“
* **§ 5 Abs 3 Satz 1:** „Die Landesregierung hat von einer Prüfung des Bedarfs abzusehen, wenn nach dem vorgesehenen Leistungsangebot ausschließlich sozialversicherungsrechtlich nicht erstattungsfähige Leistungen erbracht werden sollen.“
* **§ 5 Abs 7:** „Wenn nicht binnen drei Jahren ab Erteilung der Errichtungsbewilligung mit der Errichtung der bettenführenden Krankenanstalt begonnen wird, kann die Landesregierung die Errichtungsbewilligung zurücknehmen, sofern die Zurücknahme im Interesse der Sicherstellung einer dem Bedarf entsprechenden Krankenanstaltspflege geboten ist.“
* **§ 6 Abs 3:** „Die Betriebsbewilligung für eine von einem Sozialversicherungsträger gemäß § 4 Abs. 5 letzter Satz errichtete Krankenanstalt ist zu erteilen, wenn die Voraussetzungen nach Abs. 2 Z 2 bis 5 vorliegen.“
* **§ 27a Abs 2 Z 1:** „die Mindestversicherungssumme für jeden Versicherungsfall muss 2.000.000 Euro betragen,“
* **§ 98 Abs 4:** „Die Landesregierung kann vor Maßnahmen gemäß Abs. 1 bis 3 dem Rechtsträger der Krankenanstalt eine Frist bis zu sechs Monaten zur Behebung der Mängel einräumen.“

## Geltungsbeginn

§ 5 ab 1. Jänner 2024, §§ 6 und 98 ab 29. Dezember 2017, § 27a ab 5. August 2011 (LGBl. Nr. 70/2011; Art. II Abs 2: sechs Monate für
schon bewilligte Anstalten). Die Funktionen mit Stichtag geben davor `none`. Frühere Fassungen: § 5 verlangte bis 31. Dezember 2023 andere Bedarfsregeln, § 27a gab es
vor dem 5. August 2011 nicht.

## Rechtsprechung

* VwGH 2. 8. 2019, Ra 2019/11/0099, ECLI:AT:VWGH:2019:RA2019110099.L03 (zu einer früheren Gliederung der §§ 4 und 5): »Weder ersetzt die
  Übereinstimmung mit den Planungsvorgaben des ÖSG (Österreichischer Strukturplan Gesundheit) eine Bedarfsprüfung an Hand der gesetzlichen
  Kriterien«. Der Bedarf ist im Modell eine Wertung.
* VwGH 11. 11. 2015, 2013/11/0266, ECLI:AT:VWGH:2015:2013110266.X01: »Einer Errichtungsbewilligung nach § 4 OÖ KAG 1997 kommt keine
  dingliche Wirkung zu« (Rechtsträgerwechsel, nicht modelliert).
* VfGH 8. 6. 2006, B 239/06 (zu § 5 Abs 2 in der Fassung LGBl. Nr. 99/2005): Die Bedarfsprüfung verletzte die Erwerbsausübungsfreiheit
  nicht. Die Entscheidung betraf ein selbstständiges Ambulatorium (nicht modelliert).
* Zu § 27a ergab die Suche nach der Norm bei VwGH, VfGH und LVwG am 28. Dezember 2026 keine Treffer.

## Annahmen und Lesarten

* Ob Bedarf, Vorschriftsmäßigkeit, Ausstattung, gewährleistete Behandlung und Bedenken gegen den Bewerber vorliegen, sind Wertungen (Eingaben).
* Die sechs Monate des § 5 Abs 7 und die der Übergangsbestimmung: Ob ein Fristende am freien Tag weiterrückt, sagt der Text nicht (dazwischen `offen`/`none`).
* § 27a Abs 2 Z 2: „das Fünffache der Mindestversicherungssumme“ wird auf die gesetzliche Mindestsumme bezogen (10 Millionen Euro).
* Die Fristenunterbrechungen des Jahres 2020 (COVID-19) sind nicht berücksichtigt.

## Nicht modelliert

* Die Maßstäbe des Bedarfs (§ 5 Abs 2, 4, 5), die Sanatorien-Verhältniszahl, die Mehrstandortregel (Abs 5a) und die Auflagen (Abs 6).
* Ambulatorien und Gruppenpraxen (§§ 4a, 6a bis 6c), Verlegung und Verpachtung (§§ 7 bis 9).
* Sperre (§ 100), Entziehung des Öffentlichkeitsrechts (§ 99), Verfahren und Parteistellung.
* § 27a Abs 3 und 4 (Direktanspruch gegen den Versicherer, Meldepflichten).
* Militärische Krankenanstalten (§ 91): Sie brauchen zur Errichtung keine Bewilligung; die Funktionen setzen eine nicht militärische Anstalt voraus.
* Die Anzeige vor Baubeginn durch einen Krankenversicherungsträger (§ 4 Abs 5 Satz 2).
-/

-- Modultabelle: §§ 4 Abs 5, 5, 6, 27a, 98 Oö. KAG 1997 (Errichtung, Betrieb, Haftpflicht, Zurücknahme) | `bedarf_unerheblich`, `zu_kleine_summe`

namespace AustrianLawLean.OoeKAG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Ergebnis nur für Stichtage ab dem Beginn der modellierten Fassung; davor `none` (frühere Fassung nicht modelliert). -/
def fassungAb {α : Type} (ab stichtag : Datum) (x : α) : Option α := if Datum.lt stichtag ab then none else some x

/-- Stand eines Vertragsvergabeverfahrens der Sozialversicherung über den beantragten Leistungsumfang (§ 5 Abs 1a). -/
inductive Vergabe where
  /-- Weder anhängig noch binnen drei Monaten nach der Entscheidung über den Bedarf eingeleitet. -/
  | keines
  /-- Anhängig oder rechtzeitig eingeleitet, das Ergebnis steht noch nicht fest. -/
  | ohneErgebnis
  /-- Das Verfahren ergab eine Vertragszusage. -/
  | zusage
  /-- Das Verfahren ergab keine Vertragszusage. -/
  | keineZusage
  deriving DecidableEq, Repr

/-- Was mit dem Antrag auf Errichtung einer bettenführenden Krankenanstalt geschieht. -/
inductive Errichtung where
  | erteilen
  | versagen
  /-- § 5 Abs 1a Satz 2: Das Verfahren ist zu unterbrechen. -/
  | unterbrechen
  | offen
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 5 Abs 1 Z 1 bis 6 (Z 6: `bedenken` ist der Versagungsgrund). -/
structure Antrag where
  bedarf : Wertung
  nurNichtErstattungsfaehig : Bool
  verlegungImEinzugsgebietMitBewilligung : Bool
  anlageGesichert : Bool
  gebaeudeVorschriftsgemaess : Wertung
  apparateStandDerWissenschaft : Wertung
  behandlungGewaehrleistet : Wertung
  bedenken : Wertung
  vergabe : Vergabe

/-- § 5 Abs 3: Von der Bedarfsprüfung ist abzusehen bei ausschließlich sozialversicherungsrechtlich nicht erstattungsfähigen Leistungen
    und bei der Verlegung des Standorts einer schon bewilligten Anstalt innerhalb desselben Einzugsgebiets. -/
def bedarfEntfaellt (a : Antrag) : Bool :=
  a.nurNichtErstattungsfaehig || a.verlegungImEinzugsgebietMitBewilligung

/-- § 5 Abs 1 Z 1 bis 6. -/
def voraussetzungen (a : Antrag) : Wertung :=
  und (if bedarfEntfaellt a then .ja else a.bedarf) <|
  und (ofBool a.anlageGesichert) <|
  und a.gebaeudeVorschriftsgemaess <|
  und a.apparateStandDerWissenschaft <|
  und a.behandlungGewaehrleistet (nicht a.bedenken)

/-- § 5 Abs 1 und 1a. Solange das Ergebnis eines Vergabeverfahrens aussteht, ist das Verfahren zu unterbrechen. -/
def errichtungGeltend (a : Antrag) : Errichtung :=
  match a.vergabe with
  | .ohneErgebnis => .unterbrechen
  | .keineZusage => .versagen
  | .keines | .zusage =>
    match voraussetzungen a with
    | .ja => .erteilen
    | .nein => .versagen
    | .offen => .offen

/-- Muster: alle Voraussetzungen erfüllt. -/
def musterAntrag : Antrag :=
  { bedarf := .ja, nurNichtErstattungsfaehig := false, verlegungImEinzugsgebietMitBewilligung := false, anlageGesichert := true,
    gebaeudeVorschriftsgemaess := .ja, apparateStandDerWissenschaft := .ja, behandlungGewaehrleistet := .ja, bedenken := .nein,
    vergabe := .keines }

/-- Wer nur Leistungen anbietet, die keine Kassa ersetzt, braucht keinen Bedarf nachzuweisen: Die Entscheidung hängt dann nicht vom
    Feld `bedarf` ab. -/
theorem bedarf_unerheblich (a : Antrag) (w : Wertung) (h : a.nurNichtErstattungsfaehig = true) :
    errichtungGeltend { a with bedarf := w } = errichtungGeltend a := by
  have h1 : voraussetzungen { a with bedarf := w } = voraussetzungen a := by
    simp [voraussetzungen, bedarfEntfaellt, h]
  simp only [errichtungGeltend, h1]

example : errichtungGeltend { musterAntrag with nurNichtErstattungsfaehig := true, bedarf := .nein } = .erteilen := by decide

theorem errichtung_faelle :
    errichtungGeltend musterAntrag = .erteilen
    ∧ errichtungGeltend { musterAntrag with bedarf := .nein } = .versagen
    ∧ errichtungGeltend { musterAntrag with verlegungImEinzugsgebietMitBewilligung := true, bedarf := .nein } = .erteilen
    ∧ errichtungGeltend { musterAntrag with anlageGesichert := false, bedarf := .offen } = .versagen
    ∧ errichtungGeltend { musterAntrag with gebaeudeVorschriftsgemaess := .nein } = .versagen
    ∧ errichtungGeltend { musterAntrag with apparateStandDerWissenschaft := .nein } = .versagen
    ∧ errichtungGeltend { musterAntrag with behandlungGewaehrleistet := .nein } = .versagen
    ∧ errichtungGeltend { musterAntrag with bedenken := .ja } = .versagen
    ∧ errichtungGeltend { musterAntrag with bedenken := .offen } = .offen
    ∧ errichtungGeltend { musterAntrag with vergabe := .ohneErgebnis } = .unterbrechen
    ∧ errichtungGeltend { musterAntrag with vergabe := .keineZusage } = .versagen
    ∧ errichtungGeltend { musterAntrag with vergabe := .zusage } = .erteilen := by decide

/-- § 5 Abs 7: Wird nicht binnen drei Jahren ab Erteilung mit der Errichtung begonnen, *kann* die Landesregierung die Bewilligung
    zurücknehmen, sofern das im Interesse einer bedarfsgerechten Anstaltspflege geboten ist. `ja`: sie darf zurücknehmen.
    Ob sich die Frist an einem Wochenende oder Feiertag verlängert, sagt der Text nicht (dazwischen `offen`).
    `beginn = none`: bis `heute` nicht begonnen. -/
def zuruecknahmeWegenNichtbeginnsErlaubtGeltend (erteilung heute : Datum) (beginn : Option Datum) (imBedarfsinteresseGeboten : Wertung) : Wertung :=
  let ende := erteilung.plusJahre 3
  let tag := beginn.getD heute
  match rechtzeitigMitOderOhneVerschiebung ende tag with
  | .ja => .nein
  | .nein => imBedarfsinteresseGeboten
  | .offen => und .offen imBedarfsinteresseGeboten

/-- Erteilt am 9. März 2026: Am 9. März 2029 ist die Frist noch offen, am 10. März 2029 ist sie abgelaufen. -/
theorem nichtbeginn_grenze :
    zuruecknahmeWegenNichtbeginnsErlaubtGeltend ⟨2026, 3, 9⟩ ⟨2029, 3, 9⟩ none .ja = .nein
    ∧ zuruecknahmeWegenNichtbeginnsErlaubtGeltend ⟨2026, 3, 9⟩ ⟨2029, 3, 10⟩ none .ja = .ja
    ∧ zuruecknahmeWegenNichtbeginnsErlaubtGeltend ⟨2026, 3, 9⟩ ⟨2030, 1, 1⟩ (some ⟨2028, 5, 1⟩) .ja = .nein
    ∧ zuruecknahmeWegenNichtbeginnsErlaubtGeltend ⟨2026, 3, 9⟩ ⟨2030, 1, 1⟩ none .nein = .nein := by decide +kernel

/-- Die Voraussetzungen der Betriebsbewilligung nach § 6 Abs 2 Z 1 bis 6. `leitungenNamhaft` (Z 4) steht für: die Leitungen sind namhaft
    gemacht und ihre Bestellung wurde nicht nach § 14 Abs 5 untersagt. -/
structure Betriebsantrag where
  errichtungsbewilligung : Bool
  ausstattungSicher : Wertung
  strukturqualitaetErfuellt : Wertung
  anstaltsordnungUnbedenklich : Wertung
  leitungenNamhaft : Bool
  personalGlaubhaft : Wertung
  versicherungErforderlich : Bool
  versicherungNachgewiesen : Bool

/-- § 6 Abs 2 und 3: Ein Sozialversicherungsträger braucht für die Betriebsbewilligung nur Z 2 bis 5. -/
def betriebGeltend (sozialversicherungstraeger : Bool) (a : Betriebsantrag) : Wertung :=
  let kern := und a.ausstattungSicher <| und a.strukturqualitaetErfuellt <| und a.anstaltsordnungUnbedenklich <|
    und (ofBool a.leitungenNamhaft) a.personalGlaubhaft
  if sozialversicherungstraeger then kern
  else und (ofBool a.errichtungsbewilligung) <| und kern (ofBool (!a.versicherungErforderlich || a.versicherungNachgewiesen))

def musterBetrieb : Betriebsantrag :=
  { errichtungsbewilligung := true, ausstattungSicher := .ja, strukturqualitaetErfuellt := .ja, anstaltsordnungUnbedenklich := .ja,
    leitungenNamhaft := true, personalGlaubhaft := .ja, versicherungErforderlich := true, versicherungNachgewiesen := true }

theorem betrieb_faelle :
    betriebGeltend false musterBetrieb = .ja
    ∧ betriebGeltend false { musterBetrieb with errichtungsbewilligung := false } = .nein
    ∧ betriebGeltend false { musterBetrieb with versicherungNachgewiesen := false } = .nein
    ∧ betriebGeltend true { musterBetrieb with errichtungsbewilligung := false, versicherungNachgewiesen := false } = .ja
    ∧ betriebGeltend false { musterBetrieb with versicherungErforderlich := false, versicherungNachgewiesen := false } = .ja
    ∧ betriebGeltend false { musterBetrieb with leitungenNamhaft := false } = .nein
    ∧ betriebGeltend true { musterBetrieb with ausstattungSicher := .nein } = .nein
    ∧ betriebGeltend true { musterBetrieb with strukturqualitaetErfuellt := .nein } = .nein
    ∧ betriebGeltend true { musterBetrieb with anstaltsordnungUnbedenklich := .offen } = .offen
    ∧ betriebGeltend false { musterBetrieb with personalGlaubhaft := .nein } = .nein := by decide

/-- Wer die Anstalt betreibt (§ 27a Abs 1). -/
inductive Traeger where
  | gebietskoerperschaft
  | koerperschaftOeffentlichenRechts
  /-- Juristische Person im Eigentum einer Gebietskörperschaft oder Körperschaft öffentlichen Rechts. -/
  | eigengesellschaft
  | sonstiger
  deriving DecidableEq, Repr

/-- Beginn der Fassung von § 27a (5. August 2011, LGBl. Nr. 70/2011). -/
def versicherungAb : Datum := ⟨2011, 8, 5⟩

/-- § 27a Abs 1: Eine Haftpflichtversicherung braucht, wer nicht durch eine Gebietskörperschaft, eine Körperschaft öffentlichen Rechts
    oder deren Eigengesellschaft betrieben wird. Wer beim Inkrafttreten schon eine Betriebsbewilligung hatte, hatte sechs Monate Zeit
    (`bestandsfrist`). `none`: Tag vor dem Geltungsbeginn, oder der Tag liegt zwischen dem rechnerischen Ende der sechs Monate und dem nächsten
    Werktag. -/
def versicherungPflichtig (tag : Datum) (t : Traeger) (bewilligtVorBeginn : Bool) : Option Bool :=
  if Datum.lt tag versicherungAb then none
  else if t != .sonstiger then some false
  else if bewilligtVorBeginn then
    match rechtzeitigMitOderOhneVerschiebung (versicherungAb.plusMonate 6) tag with
    | .ja => some false
    | .nein => some true
    | .offen => none
  else some true

/-- § 27a Abs 1 Satz 2: Bei der Eigengesellschaft haftet die Körperschaft durch, wenn keine entsprechende Versicherung besteht. -/
def durchgriffGeltend (t : Traeger) (versichert : Bool) : Bool := t == .eigengesellschaft && !versichert

/-- § 27a Abs 2: Mindestversicherungssumme je Versicherungsfall (Cent: 2 000 000 Euro), Höchstgrenze je Versicherungsjahr nicht unter dem
    Fünffachen davon (`none`: keine Höchstgrenze), kein Ausschluss und keine zeitliche Begrenzung der Nachhaftung; Abs 1: der Versicherer
    muss in Österreich zum Geschäftsbetrieb berechtigt sein. Lesart: Das Fünffache bezieht sich auf die gesetzliche Mindestsumme. -/
def vertragGenuegtGeltend (versichererBerechtigt : Bool) (jeFallCent : Nat) (jeJahrCent : Option Nat) (nachhaftungBeschraenkt : Bool) : Bool :=
  versichererBerechtigt && decide (200000000 ≤ jeFallCent)
    && (match jeJahrCent with | none => true | some j => decide (1000000000 ≤ j)) && !nachhaftungBeschraenkt

theorem vertrag_grenzen :
    vertragGenuegtGeltend true 200000000 (some 1000000000) false = true
    ∧ vertragGenuegtGeltend true 199999999 none false = false
    ∧ vertragGenuegtGeltend true 200000000 (some 999999999) false = false
    ∧ vertragGenuegtGeltend true 200000000 none true = false
    ∧ vertragGenuegtGeltend false 200000000 none false = false := by decide

/-- Für jede Summe je Fall unter zwei Millionen Euro genügt der Vertrag nicht, wie hoch die Jahresgrenze auch sei. -/
theorem zu_kleine_summe (v n : Bool) (f : Nat) (j : Option Nat) (h : f < 200000000) : vertragGenuegtGeltend v f j n = false := by
  have : ¬ (200000000 ≤ f) := by omega
  simp [vertragGenuegtGeltend, this]

example : vertragGenuegtGeltend true 150000000 (some 5000000000) false = false := zu_kleine_summe _ _ _ _ (by decide)

/-- Was die Landesregierung bei einer erteilten Bewilligung tun muss oder darf (§ 98). -/
inductive Folge where
  | zuruecknehmen
  | darfZuruecknehmen
  | keine
  deriving DecidableEq, Repr

/-- § 98 Abs 2 und 3: Die Betriebsbewilligung ist zurückzunehmen oder abzuändern, wenn eine Voraussetzung weggefallen ist, ein Mangel
    nachträglich hervorkommt oder der Betrieb gesetzwidrig unterbrochen oder aufgelassen wurde; sie kann zurückgenommen werden, wenn
    sonstige schwerwiegende Mängel trotz Aufforderung nicht fristgerecht behoben werden. -/
def betriebsbewilligungGeltend (voraussetzungWeg mangelNachtraeglich gesetzwidrigUnterbrochen schwererMangelNichtBehoben : Bool) : Folge :=
  if voraussetzungWeg || mangelNachtraeglich || gesetzwidrigUnterbrochen then .zuruecknehmen
  else if schwererMangelNichtBehoben then .darfZuruecknehmen
  else .keine

theorem zuruecknahme_faelle :
    betriebsbewilligungGeltend true false false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false true false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false true false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false false true = .darfZuruecknehmen
    ∧ betriebsbewilligungGeltend false false false false = .keine := by decide

/-- § 98 Abs 4: Die Frist zur Behebung, die vorher eingeräumt werden kann, beträgt höchstens sechs Monate. -/
def behebungsfristZulaessigGeltend (monate : Nat) : Bool := decide (monate ≤ 6)

theorem behebungsfrist_grenze : behebungsfristZulaessigGeltend 6 = true ∧ behebungsfristZulaessigGeltend 7 = false := by decide

/-- § 98 Abs 1: Die Errichtungsbewilligung ist abzuändern oder zurückzunehmen, wenn eine vorgeschriebene Voraussetzung weggefallen ist oder ein
    ursprünglich bestandener, noch fortdauernder Mangel nachträglich hervorkommt. `zuruecknehmen` steht für „abzuändern oder
    zurückzunehmen“. -/
def errichtungsbewilligungEingriffGeltend (voraussetzungWeg mangelNachtraeglich : Bool) : Folge :=
  if voraussetzungWeg || mangelNachtraeglich then .zuruecknehmen else .keine

theorem eingriff_faelle :
    errichtungsbewilligungEingriffGeltend true false = .zuruecknehmen
    ∧ errichtungsbewilligungEingriffGeltend false true = .zuruecknehmen
    ∧ errichtungsbewilligungEingriffGeltend false false = .keine := by decide

/-- § 4 Abs 5 Oö. KAG: Die Errichtung einer bettenführenden Krankenanstalt durch einen Krankenversicherungsträger bedarf keiner Bewilligung. -/
def bewilligungNoetigGeltend (krankenversicherungstraeger : Bool) : Bool := !krankenversicherungstraeger

theorem versicherungstraeger_ohne_bewilligung : bewilligungNoetigGeltend true = false ∧ bewilligungNoetigGeltend false = true := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `errichtungGeltend` ab dem 1. 1. 2024. -/
def errichtung (stichtag : Datum) (a : Antrag) : Option Errichtung :=
  fassungAb ⟨2024, 1, 1⟩ stichtag (errichtungGeltend a)

/-- `betriebGeltend` ab dem 29. 12. 2017. -/
def betrieb (stichtag : Datum) (sozialversicherungstraeger : Bool) (a : Betriebsantrag) : Option Wertung :=
  fassungAb ⟨2017, 12, 29⟩ stichtag (betriebGeltend sozialversicherungstraeger a)

/-- `vertragGenuegtGeltend` ab dem 5. 8. 2011. -/
def vertragGenuegt (stichtag : Datum) (versichererBerechtigt : Bool) (jeFallCent : Nat) (jeJahrCent : Option Nat) (nachhaftungBeschraenkt : Bool) : Option Bool :=
  fassungAb ⟨2011, 8, 5⟩ stichtag (vertragGenuegtGeltend versichererBerechtigt jeFallCent jeJahrCent nachhaftungBeschraenkt)

/-- `durchgriffGeltend` ab dem 5. 8. 2011. -/
def durchgriff (stichtag : Datum) (t : Traeger) (versichert : Bool) : Option Bool :=
  fassungAb ⟨2011, 8, 5⟩ stichtag (durchgriffGeltend t versichert)

/-- `betriebsbewilligungGeltend` ab dem 29. 12. 2017. -/
def betriebsbewilligung (stichtag : Datum) (voraussetzungWeg mangelNachtraeglich gesetzwidrigUnterbrochen schwererMangelNichtBehoben : Bool) : Option Folge :=
  fassungAb ⟨2017, 12, 29⟩ stichtag (betriebsbewilligungGeltend voraussetzungWeg mangelNachtraeglich gesetzwidrigUnterbrochen schwererMangelNichtBehoben)

/-- `behebungsfristZulaessigGeltend` ab dem 29. 12. 2017. -/
def behebungsfristZulaessig (stichtag : Datum) (monate : Nat) : Option Bool :=
  fassungAb ⟨2017, 12, 29⟩ stichtag (behebungsfristZulaessigGeltend monate)

/-- `errichtungsbewilligungEingriffGeltend` ab dem 29. 12. 2017. -/
def errichtungsbewilligungEingriff (stichtag : Datum) (voraussetzungWeg mangelNachtraeglich : Bool) : Option Folge :=
  fassungAb ⟨2017, 12, 29⟩ stichtag (errichtungsbewilligungEingriffGeltend voraussetzungWeg mangelNachtraeglich)

/-- `zuruecknahmeWegenNichtbeginnsErlaubtGeltend` für einen Tag `heute` ab dem 1. 1. 2024; davor `none`. -/
def zuruecknahmeWegenNichtbeginnsErlaubt (erteilung heute : Datum) (beginn : Option Datum) (imBedarfsinteresseGeboten : Wertung) : Option Wertung :=
  fassungAb ⟨2024, 1, 1⟩ heute (zuruecknahmeWegenNichtbeginnsErlaubtGeltend erteilung heute beginn imBedarfsinteresseGeboten)

/-- Vor dem Beginn der Fassung keine Antwort der Fristfunktion. -/
theorem frist_stichtag (heute : Datum) (h : Datum.lt heute ⟨2024, 1, 1⟩ = true) (e : Datum) (b : Option Datum) (w : Wertung) :
    zuruecknahmeWegenNichtbeginnsErlaubt e heute b w = none := by
  simp [zuruecknahmeWegenNichtbeginnsErlaubt, fassungAb, h]

/-- `bewilligungNoetigGeltend` ab dem 1. 1. 2024. -/
def bewilligungNoetig (stichtag : Datum) (krankenversicherungstraeger : Bool) : Option Bool :=
  fassungAb ⟨2024, 1, 1⟩ stichtag (bewilligungNoetigGeltend krankenversicherungstraeger)

theorem bewilligung_stichtag : bewilligungNoetig ⟨2023, 12, 31⟩ true = none ∧ bewilligungNoetig ⟨2024, 1, 1⟩ true = some false := by decide +kernel

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (a : Antrag), errichtung ⟨2023, 12, 31⟩ a = none
      ∧ errichtung ⟨2024, 1, 1⟩ a = some (errichtungGeltend a)) ∧
    (∀ (sozialversicherungstraeger : Bool) (a : Betriebsantrag), betrieb ⟨2017, 12, 28⟩ sozialversicherungstraeger a = none
      ∧ betrieb ⟨2017, 12, 29⟩ sozialversicherungstraeger a = some (betriebGeltend sozialversicherungstraeger a)) ∧
    (∀ (versichererBerechtigt : Bool) (jeFallCent : Nat) (jeJahrCent : Option Nat) (nachhaftungBeschraenkt : Bool), vertragGenuegt ⟨2011, 8, 4⟩ versichererBerechtigt jeFallCent jeJahrCent nachhaftungBeschraenkt = none
      ∧ vertragGenuegt ⟨2011, 8, 5⟩ versichererBerechtigt jeFallCent jeJahrCent nachhaftungBeschraenkt = some (vertragGenuegtGeltend versichererBerechtigt jeFallCent jeJahrCent nachhaftungBeschraenkt)) ∧
    (∀ (t : Traeger) (versichert : Bool), durchgriff ⟨2011, 8, 4⟩ t versichert = none
      ∧ durchgriff ⟨2011, 8, 5⟩ t versichert = some (durchgriffGeltend t versichert)) ∧
    (∀ (voraussetzungWeg mangelNachtraeglich gesetzwidrigUnterbrochen schwererMangelNichtBehoben : Bool), betriebsbewilligung ⟨2017, 12, 28⟩ voraussetzungWeg mangelNachtraeglich gesetzwidrigUnterbrochen schwererMangelNichtBehoben = none
      ∧ betriebsbewilligung ⟨2017, 12, 29⟩ voraussetzungWeg mangelNachtraeglich gesetzwidrigUnterbrochen schwererMangelNichtBehoben = some (betriebsbewilligungGeltend voraussetzungWeg mangelNachtraeglich gesetzwidrigUnterbrochen schwererMangelNichtBehoben)) ∧
    (∀ (monate : Nat), behebungsfristZulaessig ⟨2017, 12, 28⟩ monate = none
      ∧ behebungsfristZulaessig ⟨2017, 12, 29⟩ monate = some (behebungsfristZulaessigGeltend monate)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

/-- Die sechs Monate enden rechnerisch am Sonntag, 5. Februar 2012: Am Montag, 6. Februar, ist offen, ob die Frist noch läuft. -/
theorem versicherung_uebergang :
    versicherungPflichtig ⟨2011, 8, 4⟩ .sonstiger false = none
    ∧ versicherungPflichtig ⟨2011, 8, 5⟩ .sonstiger false = some true
    ∧ versicherungPflichtig ⟨2012, 2, 5⟩ .sonstiger true = some false
    ∧ versicherungPflichtig ⟨2012, 2, 6⟩ .sonstiger true = none
    ∧ versicherungPflichtig ⟨2012, 2, 7⟩ .sonstiger true = some true
    ∧ versicherungPflichtig ⟨2026, 1, 1⟩ .eigengesellschaft false = some false
    ∧ versicherungPflichtig ⟨2026, 1, 1⟩ .koerperschaftOeffentlichenRechts false = some false
    ∧ durchgriff ⟨2026, 1, 1⟩ .eigengesellschaft false = some true
    ∧ durchgriff ⟨2026, 1, 1⟩ .eigengesellschaft true = some false
    ∧ durchgriff ⟨2026, 1, 1⟩ .sonstiger false = some false := by decide +kernel

end AustrianLawLean.OoeKAG.Bewilligung
