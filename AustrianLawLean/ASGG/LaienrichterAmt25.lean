import AustrianLawLean.ASGG.Laienrichter15
import AustrianLawLean.GebAG.Zeuge
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Laienrichter: Entsendung, Zahl, Gelöbnis, Enthebung, Entschädigung, Ablehnung (§§ 25 bis 34 ASGG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 25 (`NOR12014412`), § 26 (`NOR12015032`), § 27 (`NOR12011287`), § 28 (`NOR12011288`), § 29 (`NOR40271285`), § 30 (`NOR12011290`), § 31 (`NOR12011291`), § 32 (`NOR12015033`), § 33 (`NOR12015034`), § 34 (`NOR12011294`). Frühere Fassungen sind nicht gelesen; § 32 ist nach Art 41 Z 16 BGBl. Nr. 343/1989 auf Gebühren für Tätigkeiten anzuwenden, die nach dem 31. Juli 1989 beendet wurden (`ZPO.Uebergang1989`).

**Befund** (`asgg_entschaedigung_haelfte`): Laienrichter bekommen für versäumte Zeit die Hälfte des Stundensatzes der Zeugen auch ohne Vermögensnachteil.

Zitate:
* § 25 ASGG: „(1) Der Bund, die Länder und diejenigen Gemeinden, in denen ein Landesgericht seinen Sitz hat, haben die fachkundigen Laienrichter für die Berufsgruppe 4 zu entsenden; für den Bund obliegt diese Entsendung dem Bundeskanzler. (2) Der § 24 Z 1, 2 und 4 gilt sinngemäß; außerdem darf nur eine solche Person als fachkundiger Laienrichter entsandt werden, die in einem aufrechten Dienstverhältnis zur entsendenden Gebietskörperschaft steht.“
* § 26 ASGG: „(1) Je Vorsitzenden eines mit Arbeits- und Sozialrechtssachen betrauten Senates des jeweiligen Gerichtshofs ist mindestens die folgende Anzahl von fachkundigen Laienrichtern zu wählen (zu entsenden): 1. für die Berufsgruppe 1: 35 fachkundige Laienrichter; 2. für die Berufsgruppe 2: insgesamt 10 fachkundige Laienrichter; 3. für die Berufsgruppen 3 und 8: je insgesamt 10 fachkundige Laienrichter; 4. für die Berufsgruppen 4 und 9: je insgesamt 10 fachkundige Laienrichter; 5. für die Berufsgruppen 5 bis 7: je 15 fachkundige Laienrichter. (2) Für die in der Berufsgruppe 8 genannten Untergruppen A und B können gesondert fachkundige Laienrichter gewählt werden. (3) Sind für eine Berufsgruppe mehrere Wahlkörper (Entsendungsberechtigte) zur Wahl (Entsendung) von fachkundigen Laienrichtern berufen, so sollen sie sich über die Anzahl der von ihnen jeweils zu wählenden (zu entsendenden) fachkundigen Laienrichter verständigen, um die Erreichung der vorgesehenen Gesamtzahl sicherzustellen. Hiebei sollen sie auf den auf ihre Mitglieder (ihren wahrzunehmenden Interessenbereichen) voraussichtlich entfallenden Jahresanfall an Arbeits- und Sozialrechtssachen Bedacht nehmen. (4) Jedem Vorsitzenden eines mit Arbeits- und Sozialrechtssachen betrauten Senates ist durch Beschluß des Personalsenats eine entsprechende Anzahl bestimmter, je Berufsgruppe gewählter (entsandter) fachkundiger Laienrichter zuzuordnen; wenn ihm dies tunlich erscheint, so kann der Vorsitzende auch einen fachkundigen Laienrichter laden (§ 12 Abs. 1), der einem anderen Vorsitzenden zugeordnet ist.“
* § 27 ASGG: „Das Wahlergebnis (die verfügte Entsendung) ist dem Präsidenten des Gerichtshofs unter Angabe des Zeitpunktes der Wahl (Entsendung) sowie des Vor- und Familiennamens, des Geburtsdatums, des Berufs, der Anschrift und der Berufsgruppe (Untergruppe) jeder einzelnen zum fachkundigen Laienrichter gewählten (als fachkundiger Laienrichter entsandten) Person mitzuteilen.“
* § 28 ASGG: „Ein fachkundiger Laienrichter darf nicht gleichzeitig 1. fachkundiger Laienrichter aus dem Kreis der Arbeitgeber und aus dem Kreis der Arbeitnehmer sein oder 2. für einen im Instanzenzug übergeordneten Gerichtshof gewählt (entsandt) werden.“
* § 29 ASGG: „(1) Die zu fachkundigen Laienrichtern gewählten (entsandten) Personen haben vor ihrer ersten Verwendung als Beisitzer dem Präsidenten des Gerichtshofs, für den sie gewählt (zu dem sie entsandt) worden sind, folgendes Gelöbnis zu leisten: „Ich gelobe, die Verfassung und die anderen Gesetze der Republik Österreich unverbrüchlich zu beachten, die Pflichten meines Amtes gewissenhaft, uneigennützig, unparteiisch und ohne Unterschied der Person – besonders ohne Rücksicht auf deren Angehörigkeit zum Kreis der Arbeitgeber oder der Arbeitnehmer – zu erfüllen.“ (2) Der Präsident des Gerichtshofs kann die Abnahme des Gelöbnisses den Vorsitzenden der Senate überlassen. (3) Die Leistung des Gelöbnisses ist in das Beeidigungsbuch einzutragen. (4) Nach Leistung des Gelöbnisses ist dem fachkundigen Laienrichter gebührenfrei eine Urkunde auszustellen. Sie hat zu enthalten: 1. den Vor- und Familiennamen, das Geburtsdatum und den Beruf des fachkundigen Laienrichters, 2. das Gericht, die Berufsgruppe (Untergruppe), für die der fachkundige Laienrichter gewählt (entsandt) worden ist, und die Zugehörigkeit zum Kreis der Arbeitgeber oder zu dem der Arbeitnehmer, 3. die Amtsdauer und 4. einen Hinweis auf das Gelöbnis und dessen Wortlaut. (5) Die fachkundigen Laienrichter dürfen ihr Amt erst nach Leistung des Gelöbnisses ausüben.“
* § 30 ASGG: „(1) Ein fachkundiger Laienrichter ist seines Amtes zu entheben, wenn 1. er nicht nach § 23 gewählt (nach § 25 Abs. 1 entsandt) worden ist; 2. im Zeitpunkt seiner Wahl (Entsendung) a) sein passives Wahlrecht (die Entsendungsvoraussetzungen) nach § 24 (§ 25 Abs. 2) nicht gegeben war (waren) oder b) Umstände vorlagen, mit denen das Amt eines fachkundigen Laienrichters unvereinbar ist; 3. nach seiner Wahl (Entsendung) a) sein passives Wahlrecht (die Entsendungsvoraussetzungen) nach § 24 Z 2 und 4 (§ 25 Abs. 2) weggefallen ist (sind) oder b) Umstände eingetreten sind, mit denen das Amt eines fachkundigen Laienrichters unvereinbar ist; 4. er ohne genügende Entschuldigung die Pflichten seines Amtes wiederholt vernachlässigt; 5. er ein Verhalten setzt, das dem Ansehen des Amtes eines fachkundigen Laienrichters zuwiderläuft; 6. er die Leistung des Gelöbnisses verweigert; oder 7. er selbst um seine Amtsenthebung ersucht. (2) Ferner sind ihres Amtes zu entheben: 1. ein gewählter fachkundiger Laienrichter, der die Voraussetzung nach § 24 Z 3 verliert, wenn er zum fachkundigen Laienrichter des anderen Kreises wählbar wird, oder 2. ein entsandter fachkundiger Laienrichter, dessen Dienstverhältnis zur entsendenden Gebietskörperschaft nicht mehr aufrecht ist. (3) Über die Enthebung nach Abs. 1 Z 1 bis 4 und 6 sowie Abs. 2 hat das Gericht, das im Sinne des § 90 RDG, BGBl. Nr. 305/1961, Dienstgericht wäre, in dem nach § 93 Abs. 1 RDG vorgesehenen Verfahren, über die Enthebung nach Abs. 1 Z 5 das Gericht, das im Sinne des § 111 RDG Disziplinargericht wäre, in dem nach §§ 112 bis 120, 122 bis 149, 151, 152 lit. a, 153, 154, 155 Abs. 1, 157, 161 bis 165 vorgesehenen Verfahren mit der Maßgabe zu entscheiden, daß außer der Enthebung keine Strafe verhängt werden darf. (4) Über die Enthebung nach Abs. 1 Z 7 hat der Präsident desjenigen Gerichtshofs zu entscheiden, für den der fachkundige Laienrichter gewählt (zu dem er entsandt) worden ist.“
* § 31 ASGG: „Die fachkundigen Laienrichter haben dem Präsidenten des Gerichtshofs (dem Vorsitzenden des Senats) umgehend bekanntzugeben: 1. jeden Umstand, der sie daran hindert, einer Ladung als fachkundiger Laienrichter nachzukommen, 2. jeden Wohnungswechsel, 3. das Eintreten einer länger dauernden Verhinderung an ihrer Amtsausübung, 4. den Eintritt einer Unvereinbarkeit und 5. den Verlust ihres passiven Wahlrechts nach § 24 Z 2 bis 4 beziehungsweise der diesbezüglichen Entsendungsvoraussetzungen (§ 25 Abs. 2).“
* § 32 ASGG: „Fachkundige Laienrichter haben Anspruch auf 1. Ersatz der Reise- und Aufenthaltskosten sowie auf Entschädigung für Zeitversäumnis entsprechend den für Zeugen geltenden Bestimmungen des GebAG 1975, BGBl. Nr. 136; 2. die Hälfte des im § 18 Abs. 1 Z 1 GebAG 1975 jeweils genannten Betrags als Entschädigung für Zeitversäumnis unabhängig vom Vorliegen eines Vermögensnachteils.“
* § 33 ASGG: „(1) Die fachkundigen Laienrichter sind mit ihren Vor- und Familiennamen, ihren Geburtsdaten, den Zeitpunkten ihrer Wahl (Entsendung), ihren Berufen, Anschriften und nach Möglichkeit ihren Fernsprechnummern sowie den Vorsitzenden, denen sie zugeordnet sind, in Listen getrennt nach ihrer Zugehörigkeit zum Kreis der Arbeitgeber und zu dem der Arbeitnehmer zu erfassen, und zwar innerhalb der jeweiligen Liste getrennt nach den sich aus der Anlage ./1 ergebenden Berufsgruppen. (2) Jedem, der ein rechtliches Interesse an der Kenntnis der gewählten (entsandten) fachkundigen Laienrichter glaubhaft macht, ist Einsicht in Listen zu gewähren, die die Angaben nach Abs. 1, jedoch nicht die Anschriften und Fernsprechnummern der fachkundigen Laienrichter enthalten. (3) Die Listen sind vom Präsidenten des jeweiligen Gerichtshofs zu führen; er hat, sofern ein rechtliches Interesse nicht ausreichend glaubhaft gemacht wird, durch unanfechtbaren Beschluß die Einsichtnahme abzulehnen.“
* § 34 ASGG: „Fachkundige Laienrichter können auch deshalb abgelehnt werden, weil sie im Zeitpunkt ihrer Wahl (Entsendung) oder danach vom passiven Wahlrecht nach § 24 Abs. 1 Z 2 bis 4 ausgeschlossen waren (die diesbezüglichen Entsendungsvoraussetzungen nach § 25 Abs. 2 nicht erfüllt haben) oder weil Umstände vorliegen, mit denen das Amt eines fachkundigen Laienrichters unvereinbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (Justiz, Suchform `ASGG §25` bis `ASGG §33`, je 0 Treffer; andere Suchformen nicht abgefragt). `ASGG §34`: 1 Treffer. VwGH und VfGH nicht abgefragt.
* § 34, OGH **RS0107529** (`ECLI:AT:OGH0002:1997:RS0107529`, 10ObS148/97f): »Aus dem Wort "auch" in § 34 ASGG ergibt sich, daß daneben auch die allgemeinen Ablehnungsgründe nach den §§ 19 und 20 JN Geltung besitzen.« Die Gründe der JN sind nicht modelliert.

## Spannungen

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 34 nennt ‚§ 24 Abs. 1 Z 2 bis 4‘, § 24 hat keine Absätze (schon in der Stammfassung, BGBl. Nr. 104/1985, so gedruckt); das Modell liest ‚§ 24 Z 2 bis 4‘.
* § 30 Abs 1 Z 3 lit a nennt von § 24 nur die Z 2 und 4; der Verlust der Voraussetzung der Z 3 steht in Abs 2 Z 1, das Alter (Z 1) in keiner der beiden.
* § 32 Z 1 (Entschädigung wie Zeugen) und Z 2 (halber Satz ohne Nachweis eines Nachteils): Ob Z 2 neben Z 1 gebührt, sagt der Text nicht ausdrücklich. Gerechnet ist nur Z 2.
* § 32 Z 2 nennt den ‚in § 18 Abs. 1 Z 1 GebAG 1975 jeweils genannten Betrag‘; er gilt je begonnene Stunde (Lesart, dass auch die Hälfte je begonnene Stunde gerechnet wird).

## Befunde

* **Mindestzahlen (`asgg_mindestzahlen`):** Je Vorsitzenden sind für die Berufsgruppe 1 mindestens 35 Laienrichter zu wählen, für 2, 3, 4, 8 und 9 je 10, für 5 bis 7 je 15.
* **Unvereinbarkeit (`asgg_unvereinbar_faelle`):** Niemand darf gleichzeitig Laienrichter beider Kreise sein oder zusätzlich für ein übergeordnetes Gericht gewählt werden.
* **Gelöbnis (`asgg_ohne_geloebnis_kein_amt`):** Ohne Gelöbnis darf das Amt nicht ausgeübt werden.
* **Enthebung (`asgg_enthebung_faelle`, `asgg_alter_kein_enthebungsgrund`):** Wer nach der Wahl 65 wird, fällt unter keinen Grund des § 30.
* **Entschädigung (`asgg_entschaedigung_haelfte`):** Seit 2024 sind es 10,30 Euro je begonnene Stunde, ohne Nachweis eines Vermögensnachteils.
* **Listen (`asgg_listeneinsicht`):** Einsicht gibt es nur bei glaubhaft gemachtem rechtlichem Interesse, ohne Anschrift und Telefonnummer.

## Annahmen

* Tatsachen sind Eingaben; „ohne genügende Entschuldigung“, „wiederholt“, „dem Ansehen zuwiderläuft“, „tunlich“ und das glaubhafte Interesse sind Wertungen.
* Für das Alter und die weiteren Voraussetzungen der Entsendung wird `ASGG.Laienrichter15.voraussetzungen24` ohne die Zugehörigkeit zur Berufsgruppe (Z 3 gilt nach § 25 Abs 2 nicht) verwendet.

## Nicht modelliert

Die allgemeinen Ablehnungsgründe der JN, das Verfahren der Enthebung nach dem RDG.
* @nicht-modelliert 10000813/p32/z1: Verweisung auf die Zeugenregeln des GebAG (Reise- und Aufenthaltskosten, Zeitversäumnis); die Beträge rechnet `GebAG.Zeuge`, ob sie neben Z 2 zustehen, sagt der Text nicht.
* @nicht-modelliert 10000813/p26/abs3: Soll-Vorschrift über die Verständigung der Wahlkörper ohne Rechtsfolge.
* @nicht-modelliert 10000813/p29/abs3: Eintragung in das Beeidigungsbuch: Aktenführung ohne Rechtsfolge.
* @nicht-modelliert 10000813/p33/abs1: Inhalt und Gliederung der Listen, die das Gericht führt; die für Einsehende maßgebenden Angaben stehen bei Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 34 ASGG (Laienrichter: Entsendung, Zahl, Gelöbnis, Enthebung, Entschädigung), OGH RS0107529 | `asgg_mindestzahlen`, `asgg_enthebung_faelle`, `asgg_entschaedigung_haelfte`

namespace AustrianLawLean.ASGG.LaienrichterAmt25

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ASGG.Laienrichter15 (Bewerber voraussetzungen24 musterBewerber)

/-! ## § 25: Entsendung durch Gebietskörperschaften -/

inductive Koerperschaft where
  | bund
  | land
  | gemeinde (landesgerichtSitz : Bool)
  deriving DecidableEq, Repr

/-- § 25 Abs 1: Wer die Laienrichter der Berufsgruppe 4 zu entsenden hat. Die Aufzählung nennt nur Bund, Länder und die Gemeinden mit
    Sitz eines Landesgerichts. @key 10000813/p25/abs1 -/
def hatZuEntsenden : Koerperschaft → Bool
  | .bund => true
  | .land => true
  | .gemeinde sitz => sitz

/-- § 25 Abs 2: Voraussetzungen für die Entsendung: § 24 Z 1, 2 und 4 sinngemäß und ein aufrechtes Dienstverhältnis zur entsendenden
    Körperschaft. `ja` heißt: die Voraussetzungen sind erfüllt, nicht: entsandt. @key 10000813/p25/abs2 -/
def entsendbar (stichtag : Datum) (b : Bewerber) (dienstverhaeltnisAufrecht : Bool) : Option Wertung :=
  (voraussetzungen24 stichtag { b with beruf := .angehoerig }).map fun w => Wertung.und (Wertung.ofBool dienstverhaeltnisAufrecht) w

theorem asgg_entsendung_faelle :
    hatZuEntsenden .bund = true ∧ hatZuEntsenden .land = true ∧ hatZuEntsenden (.gemeinde true) = true ∧
    hatZuEntsenden (.gemeinde false) = false ∧
    entsendbar ⟨2027, 1, 1⟩ musterBewerber true = some .ja ∧
    entsendbar ⟨2027, 1, 1⟩ musterBewerber false = some .nein ∧
    entsendbar ⟨2027, 1, 1⟩ { musterBewerber with beruf := .nie } true = some .ja ∧
    entsendbar ⟨2027, 1, 1⟩ { musterBewerber with bereit := false } true = some .nein := by
  decide +kernel

/-! ## § 26: Zahl und Zuordnung -/

/-- § 26 Abs 1: Mindestzahl der zu wählenden (zu entsendenden) Laienrichter je Vorsitzenden und Berufsgruppe.
    @key 10000813/p26/abs1/satz1
    @key 10000813/p26/abs1/z1
    @key 10000813/p26/abs1/z2
    @key 10000813/p26/abs1/z3
    @key 10000813/p26/abs1/z4
    @key 10000813/p26/abs1/z5 -/
def mindestzahlJeVorsitzendem : Nat → Option Nat
  | 1 => some 35
  | 2 => some 10
  | 3 | 4 | 8 | 9 => some 10
  | 5 | 6 | 7 => some 15
  | _ => none

theorem asgg_mindestzahlen :
    [1, 2, 3, 4, 5, 6, 7, 8, 9].map mindestzahlJeVorsitzendem =
      [some 35, some 10, some 10, some 10, some 15, some 15, some 15, some 10, some 10] ∧
    mindestzahlJeVorsitzendem 0 = none ∧ mindestzahlJeVorsitzendem 10 = none := by
  decide

/-- Untergruppen A und B der Berufsgruppe 8. -/
def gesondertWaehlbar (berufsgruppe : Nat) : Ausgang := if berufsgruppe = 8 then .besteht else .nichtGeregelt

/-- § 26 Abs 2: Nur für die Untergruppen der Berufsgruppe 8 ist die gesonderte Wahl vorgesehen. @key 10000813/p26/abs2 -/
theorem asgg_untergruppen : gesondertWaehlbar 8 = .besteht ∧ gesondertWaehlbar 7 = .nichtGeregelt := by decide

/-- Wem der Laienrichter durch Beschluss des Personalsenats zugeordnet ist. -/
inductive Zuordnung where
  | demLadenden
  | einemAnderen
  | keinem
  deriving DecidableEq, Repr

/-- § 26 Abs 4: Darf der Vorsitzende den Laienrichter laden? Die ihm durch Beschluss des Personalsenats Zugeordneten ja; einen, der
    einem anderen zugeordnet ist, wenn ihm das tunlich erscheint; für nicht Zugeordnete sagt Abs 4 nichts. Ein Verstoß gegen Abs 4
    kann nicht geltend gemacht werden (§ 37 Abs 2, `ASGG.Zustaendigkeitsmangel37`).
    @key 10000813/p26/abs4 -/
def ladungZulaessig (z : Zuordnung) (tunlich : Wertung) : Ausgang :=
  match z with
  | .demLadenden => .besteht
  | .keinem => .nichtGeregelt
  | .einemAnderen => match tunlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen

theorem asgg_fremde_ladung :
    ladungZulaessig .demLadenden .nein = .besteht ∧ ladungZulaessig .keinem .ja = .nichtGeregelt ∧
    ladungZulaessig .einemAnderen .ja = .besteht ∧ ladungZulaessig .einemAnderen .nein = .nichtGeregelt ∧
    ladungZulaessig .einemAnderen .offen = .offen := by decide

/-! ## § 27: Bekanntgabe -/

structure Mitteilung where
  zeitpunkt : Bool
  vorUndFamilienname : Bool
  geburtsdatum : Bool
  beruf : Bool
  anschrift : Bool
  berufsgruppe : Bool

/-- § 27: Alle Angaben, die dem Präsidenten mitzuteilen sind. @key 10000813/p27/t1 -/
def mitteilungVollstaendig (m : Mitteilung) : Bool :=
  m.zeitpunkt && m.vorUndFamilienname && m.geburtsdatum && m.beruf && m.anschrift && m.berufsgruppe

theorem asgg_mitteilung_faelle :
    mitteilungVollstaendig ⟨true, true, true, true, true, true⟩ = true ∧
    mitteilungVollstaendig ⟨false, true, true, true, true, true⟩ = false ∧
    mitteilungVollstaendig ⟨true, false, true, true, true, true⟩ = false ∧
    mitteilungVollstaendig ⟨true, true, false, true, true, true⟩ = false ∧
    mitteilungVollstaendig ⟨true, true, true, false, true, true⟩ = false ∧
    mitteilungVollstaendig ⟨true, true, true, true, false, true⟩ = false ∧
    mitteilungVollstaendig ⟨true, true, true, true, true, false⟩ = false := by decide

/-! ## § 28: Unvereinbarkeit -/

/-- § 28: Unvereinbar ist es, gleichzeitig Laienrichter aus beiden Kreisen zu sein oder (zusätzlich) für einen im Instanzenzug
    übergeordneten Gerichtshof gewählt zu werden.
    @key 10000813/p28/t1/satz1
    @key 10000813/p28/z1
    @key 10000813/p28/z2 -/
def unvereinbar (arbeitgeberKreis arbeitnehmerKreis auchFuerUebergeordneten : Bool) : Bool :=
  (arbeitgeberKreis && arbeitnehmerKreis) || auchFuerUebergeordneten

theorem asgg_unvereinbar_faelle :
    unvereinbar true true false = true ∧ unvereinbar true false true = true ∧ unvereinbar false true true = true ∧
    unvereinbar true false false = false ∧ unvereinbar false true false = false := by decide

/-! ## § 29: Gelöbnis -/

/-- § 29 Abs 5 und Abs 1: Ohne Gelöbnis darf das Amt nicht ausgeübt werden; mit Gelöbnis sagt Abs 5 nicht mehr.
    @key 10000813/p29/abs1
    @key 10000813/p29/abs5 -/
def amtAusuebbar (gelobt : Bool) : Ausgang := if gelobt then .nichtGeregelt else .ausgeschlossen

theorem asgg_ohne_geloebnis_kein_amt : amtAusuebbar false = .ausgeschlossen ∧ amtAusuebbar true = .nichtGeregelt := by decide

/-- § 29 Abs 2: Der Präsident kann die Abnahme den Vorsitzenden überlassen. @key 10000813/p29/abs2 -/
def abnahmeDurchVorsitzenden (praesidentUeberlaesst : Bool) : Ausgang :=
  if praesidentUeberlaesst then .besteht else .nichtGeregelt

theorem asgg_abnahme : abnahmeDurchVorsitzenden true = .besteht ∧ abnahmeDurchVorsitzenden false = .nichtGeregelt := by decide

structure Urkunde where
  gebuehrenfrei : Bool
  persoenlicheDaten : Bool
  gerichtGruppeKreis : Bool
  amtsdauer : Bool
  geloebnisWortlaut : Bool

/-- § 29 Abs 4: Die Urkunde nach dem Gelöbnis: gebührenfrei, mit den Angaben der Z 1 bis 4.
    @key 10000813/p29/abs4/satz1
    @key 10000813/p29/abs4/satz2
    @key 10000813/p29/abs4/z1
    @key 10000813/p29/abs4/z2
    @key 10000813/p29/abs4/z3
    @key 10000813/p29/abs4/z4 -/
def urkundeEntspricht (u : Urkunde) : Bool :=
  u.gebuehrenfrei && u.persoenlicheDaten && u.gerichtGruppeKreis && u.amtsdauer && u.geloebnisWortlaut

theorem asgg_urkunde :
    urkundeEntspricht ⟨true, true, true, true, true⟩ = true ∧ urkundeEntspricht ⟨false, true, true, true, true⟩ = false ∧
    urkundeEntspricht ⟨true, false, true, true, true⟩ = false ∧ urkundeEntspricht ⟨true, true, false, true, true⟩ = false ∧
    urkundeEntspricht ⟨true, true, true, false, true⟩ = false ∧ urkundeEntspricht ⟨true, true, true, true, false⟩ = false := by
  decide

/-! ## § 30: Amtsenthebung -/

/-- Die Enthebungsgründe des § 30. -/
inductive Grund where
  | nichtGewaehltOderEntsandt
  | beiWahlKeinWahlrechtOderUnvereinbar
  | danachWahlrechtZ2oder4OderUnvereinbar
  | pflichtenVernachlaessigt
  | ansehen
  | geloebnisVerweigert
  | eigenesErsuchen
  | verlustZ3UndAnderenKreisWaehlbar
  | dienstverhaeltnisBeendet
  deriving DecidableEq, Repr

structure Lage30 where
  entsandt : Bool
  nichtNachParagraf23oder25 : Bool
  /-- im Zeitpunkt der Wahl fehlte das Wahlrecht nach § 24 (bei Entsandten die Voraussetzungen nach § 25 Abs 2) -/
  beiWahlKeinWahlrecht : Bool
  beiWahlUnvereinbar : Bool
  /-- nach der Wahl Voraussetzungen des § 24 Z 2 oder 4 (§ 25 Abs 2) weggefallen -/
  danachZ2oder4Weg : Bool
  danachUnvereinbar : Bool
  ohneEntschuldigungWiederholtVernachlaessigt : Wertung
  verhaltenGegenAnsehen : Wertung
  geloebnisVerweigert : Bool
  ersuchtSelbst : Bool
  verlustZ3 : Bool
  fuerAnderenKreisWaehlbar : Bool
  dienstverhaeltnisAufrecht : Bool

/-- § 30 Abs 1 und 2: Ist ein bestimmter Grund gegeben? Die Abs 2 Z 1 gilt nur für gewählte, Z 2 nur für entsandte Laienrichter.
    @key 10000813/p30/abs1/satz1
    @key 10000813/p30/abs1/z1
    @key 10000813/p30/abs1/z2
    @key 10000813/p30/abs1/z3
    @key 10000813/p30/abs1/z4
    @key 10000813/p30/abs1/z5
    @key 10000813/p30/abs1/z6
    @key 10000813/p30/abs1/z7
    @key 10000813/p30/abs2/satz1
    @key 10000813/p30/abs2/z1
    @key 10000813/p30/abs2/z2 -/
def grundGegeben (l : Lage30) : Grund → Wertung
  | .nichtGewaehltOderEntsandt => Wertung.ofBool l.nichtNachParagraf23oder25
  | .beiWahlKeinWahlrechtOderUnvereinbar => Wertung.ofBool (l.beiWahlKeinWahlrecht || l.beiWahlUnvereinbar)
  | .danachWahlrechtZ2oder4OderUnvereinbar => Wertung.ofBool (l.danachZ2oder4Weg || l.danachUnvereinbar)
  | .pflichtenVernachlaessigt => l.ohneEntschuldigungWiederholtVernachlaessigt
  | .ansehen => l.verhaltenGegenAnsehen
  | .geloebnisVerweigert => Wertung.ofBool l.geloebnisVerweigert
  | .eigenesErsuchen => Wertung.ofBool l.ersuchtSelbst
  | .verlustZ3UndAnderenKreisWaehlbar => Wertung.ofBool (!l.entsandt && l.verlustZ3 && l.fuerAnderenKreisWaehlbar)
  | .dienstverhaeltnisBeendet => Wertung.ofBool (l.entsandt && !l.dienstverhaeltnisAufrecht)

def alleGruende : List Grund :=
  [.nichtGewaehltOderEntsandt, .beiWahlKeinWahlrechtOderUnvereinbar, .danachWahlrechtZ2oder4OderUnvereinbar,
    .pflichtenVernachlaessigt, .ansehen, .geloebnisVerweigert, .eigenesErsuchen, .verlustZ3UndAnderenKreisWaehlbar,
    .dienstverhaeltnisBeendet]

/-- § 30: Ist der Laienrichter zu entheben? `besteht`, wenn ein Grund feststeht; `offen`, wenn keiner feststeht und eine Wertung
    offen ist; sonst nennt § 30 keinen Grund (`nichtGeregelt`). -/
def enthebung (l : Lage30) : Ausgang :=
  match alleGruende.foldl (fun w g => Wertung.oder w (grundGegeben l g)) .nein with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Wer nichts davon erfüllt. -/
def musterLage30 : Lage30 := ⟨false, false, false, false, false, false, .nein, .nein, false, false, false, false, true⟩

theorem asgg_enthebung_faelle :
    enthebung musterLage30 = .nichtGeregelt ∧
    enthebung { musterLage30 with nichtNachParagraf23oder25 := true } = .besteht ∧
    enthebung { musterLage30 with beiWahlKeinWahlrecht := true } = .besteht ∧
    enthebung { musterLage30 with beiWahlUnvereinbar := true } = .besteht ∧
    enthebung { musterLage30 with danachZ2oder4Weg := true } = .besteht ∧
    enthebung { musterLage30 with danachUnvereinbar := true } = .besteht ∧
    enthebung { musterLage30 with ohneEntschuldigungWiederholtVernachlaessigt := .ja } = .besteht ∧
    enthebung { musterLage30 with verhaltenGegenAnsehen := .offen } = .offen ∧
    enthebung { musterLage30 with geloebnisVerweigert := true } = .besteht ∧
    enthebung { musterLage30 with ersuchtSelbst := true } = .besteht ∧
    enthebung { musterLage30 with verlustZ3 := true, fuerAnderenKreisWaehlbar := true } = .besteht ∧
    enthebung { musterLage30 with verlustZ3 := true } = .nichtGeregelt ∧
    enthebung { musterLage30 with entsandt := true, verlustZ3 := true, fuerAnderenKreisWaehlbar := true } = .nichtGeregelt ∧
    enthebung { musterLage30 with entsandt := true, dienstverhaeltnisAufrecht := false } = .besteht ∧
    enthebung { musterLage30 with dienstverhaeltnisAufrecht := false } = .nichtGeregelt ∧
    enthebung { musterLage30 with verhaltenGegenAnsehen := .offen, ersuchtSelbst := true } = .besteht := by
  decide

/-- Das Alter ist in § 30 nicht genannt: Kein Feld der Lage beschreibt es, und ohne einen genannten Grund bleibt es bei
    `nichtGeregelt`. -/
theorem asgg_alter_kein_enthebungsgrund (l : Lage30) (h : ∀ g, grundGegeben l g = .nein) : enthebung l = .nichtGeregelt := by
  simp [enthebung, alleGruende, h, Wertung.oder]

inductive Stelle30 where
  | dienstgericht
  | disziplinargericht
  | praesidentDesGerichtshofs
  deriving DecidableEq, Repr

/-- § 30 Abs 3 und 4: Wer entscheidet.
    @key 10000813/p30/abs3
    @key 10000813/p30/abs4 -/
def entscheidet : Grund → Stelle30
  | .ansehen => .disziplinargericht
  | .eigenesErsuchen => .praesidentDesGerichtshofs
  | _ => .dienstgericht

/-- § 30 Abs 3 letzter Halbsatz: Im Verfahren wegen ansehenswidrigen Verhaltens (Abs 1 Z 5) darf außer der Enthebung keine Strafe
    verhängt werden; für die anderen Gründe sagt der Halbsatz nichts.
    @key 10000813/p30/abs3 -/
def strafeNebenEnthebung : Grund → Ausgang
  | .ansehen => .ausgeschlossen
  | _ => .nichtGeregelt

theorem asgg_keine_nebenstrafe :
    strafeNebenEnthebung .ansehen = .ausgeschlossen ∧ strafeNebenEnthebung .pflichtenVernachlaessigt = .nichtGeregelt := by decide

theorem asgg_wer_entscheidet :
    alleGruende.map entscheidet =
      [.dienstgericht, .dienstgericht, .dienstgericht, .dienstgericht, .disziplinargericht, .dienstgericht,
        .praesidentDesGerichtshofs, .dienstgericht, .dienstgericht] := by decide

/-! ## § 31: Meldepflicht -/

inductive Umstand where
  | verhindertBeiLadung
  | wohnungswechsel
  | laengereVerhinderung
  | unvereinbarkeit
  | verlustWahlrechtZ2bis4
  | ueberschreitenDerAltersgrenze
  deriving DecidableEq, Repr

/-- § 31: Was umgehend bekanntzugeben ist. Die Altersgrenze (§ 24 Z 1) nennt Z 5 nicht.
    @key 10000813/p31/t1/satz1
    @key 10000813/p31/z1
    @key 10000813/p31/z2
    @key 10000813/p31/z3
    @key 10000813/p31/z4
    @key 10000813/p31/z5 -/
def meldepflicht : Umstand → Ausgang
  | .ueberschreitenDerAltersgrenze => .nichtGeregelt
  | _ => .besteht

theorem asgg_meldepflicht :
    [Umstand.verhindertBeiLadung, .wohnungswechsel, .laengereVerhinderung, .unvereinbarkeit, .verlustWahlrechtZ2bis4].map
      meldepflicht = List.replicate 5 .besteht ∧ meldepflicht .ueberschreitenDerAltersgrenze = .nichtGeregelt := by decide

/-! ## § 32: Entschädigung -/

/-- § 32 Z 2: Die Hälfte des Stundensatzes nach § 18 Abs 1 Z 1 GebAG je begonnene Stunde, unabhängig vom Vermögensnachteil, auf volle
    10 Cent (§ 20 Abs 3 GebAG). `none` vor 2002. `tag` ist der Tag, an dem die Tätigkeit begonnen hat, `minuten` die versäumte Zeit.
    @key 10000813/p32/t1/satz1
    @key 10000813/p32/z2 -/
def entschaedigungZ2Cent (tag : AustrianLawLean.AVG.Fristen.Tag) (minuten : Nat) : Option Nat :=
  (AustrianLawLean.GebAG.Zeuge.stufeAm tag).map fun s =>
    AustrianLawLean.GebAG.Zeuge.runde10
      (AustrianLawLean.GebAG.Zeuge.begonneneStunden minuten * AustrianLawLean.GebAG.Zeuge.betrag s .zeit / 2)

theorem asgg_entschaedigung_haelfte :
    entschaedigungZ2Cent (AustrianLawLean.AVG.Fristen.tagNr 2027 1 4) 60 = some 1030 ∧
    entschaedigungZ2Cent (AustrianLawLean.AVG.Fristen.tagNr 2027 1 4) 61 = some 2060 ∧
    entschaedigungZ2Cent (AustrianLawLean.AVG.Fristen.tagNr 2027 1 4) 180 = some 3090 ∧
    entschaedigungZ2Cent (AustrianLawLean.AVG.Fristen.tagNr 2023 12 31) 60 = some 710 ∧
    entschaedigungZ2Cent (AustrianLawLean.AVG.Fristen.tagNr 2006 1 1) 60 = some 610 ∧
    entschaedigungZ2Cent (AustrianLawLean.AVG.Fristen.tagNr 2001 12 31) 60 = none ∧
    entschaedigungZ2Cent (AustrianLawLean.AVG.Fristen.tagNr 2027 1 4) 0 = some 0 := by decide +kernel

/-! ## § 33: Listen und Einsicht -/

/-- Die Angaben der Liste nach § 33 Abs 1. -/
inductive Angabe where
  | name
  | geburtsdatum
  | wahlzeitpunkt
  | beruf
  | anschrift
  | telefon
  | vorsitzende
  deriving DecidableEq, Repr

/-- § 33 Abs 2: Welche Angaben die Liste für Einsehende enthält. @key 10000813/p33/abs2 -/
def inEinsichtsliste : Angabe → Bool
  | .anschrift | .telefon => false
  | _ => true

/-- § 33 Abs 2 und 3: Einsicht nur bei glaubhaft gemachtem rechtlichem Interesse; sonst lehnt der Präsident unanfechtbar ab.
    @key 10000813/p33/abs3 -/
def einsicht (interesseGlaubhaft : Wertung) : Ausgang :=
  match interesseGlaubhaft with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

theorem asgg_listeneinsicht :
    einsicht .ja = .besteht ∧ einsicht .nein = .ausgeschlossen ∧ einsicht .offen = .offen ∧
    [Angabe.name, .geburtsdatum, .wahlzeitpunkt, .beruf, .anschrift, .telefon, .vorsitzende].map inEinsichtsliste =
      [true, true, true, true, false, false, true] := by decide

/-! ## § 34: Ablehnung -/

/-- § 34: Der zusätzliche Ablehnungsgrund („auch“): damals oder später fehlende Voraussetzungen nach § 24 Z 2 bis 4 (bei Entsandten
    nach § 25 Abs 2) oder eine Unvereinbarkeit. Die allgemeinen Gründe der §§ 19 und 20 JN bleiben daneben (OGH RS0107529).
    @key 10000813/p34/t1 -/
def ablehnungsgrundNach34 (fehlteOderFehltZ2bis4 unvereinbarkeit : Wertung) : Ausgang :=
  match Wertung.oder fehlteOderFehltZ2bis4 unvereinbarkeit with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

theorem asgg_ablehnung_laienrichter34 :
    ablehnungsgrundNach34 .ja .nein = .besteht ∧ ablehnungsgrundNach34 .nein .ja = .besteht ∧
    ablehnungsgrundNach34 .nein .nein = .nichtGeregelt ∧ ablehnungsgrundNach34 .offen .nein = .offen := by decide

end AustrianLawLean.ASGG.LaienrichterAmt25
