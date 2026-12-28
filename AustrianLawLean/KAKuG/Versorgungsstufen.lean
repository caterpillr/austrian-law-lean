import AustrianLawLean.Grundlagen.Wertung

/-!
# Welche Abteilungen ein Spital haben muss (§§ 2a, 2b, 2c KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 2a (`NOR40211911`), § 2b (`NOR40258570`), § 2c (`NOR40211913`).

* **Drei Stufen:** Allgemeine Krankenanstalten sind Standard-, Schwerpunkt- oder Zentralkrankenanstalten.
* **Kleines Spital:** Es braucht mindestens zwei Abteilungen, eine davon für Innere Medizin, und eine ambulante Grundversorgung für Verletzte und andere chirurgische Akutfälle. Dafür kann das Land auch eine Zusammenarbeit mit anderen zulassen.
* **Schwerpunktspital:** Es braucht mindestens zehn bestimmte Abteilungen, darunter Chirurgie, Kinderheilkunde und Psychiatrie. Einzelne Abteilungen und Einrichtungen dürfen fehlen, wenn das Land es erlaubt, ein anderes Spital der Region sie hat und kein zusätzlicher Bedarf besteht. Auch ein Fachschwerpunkt kann eine Abteilung ersetzen.
* **Kleinere Einheiten:** Statt oder neben Abteilungen gibt es Departments, Fachschwerpunkte, Wochenkliniken und Tageskliniken. Außer den Departments dürfen sie zeitweise schließen.
* **Nur wenn das Land sie vorsieht:** Kleinere Einheiten gibt es nur, soweit das Landesgesetz sie zulässt (§ 2a Abs 5). Das setzen alle Funktionen dazu voraus.
* **Anbindung:** Fachschwerpunkte, Wochen- und Tageskliniken brauchen eine Abteilung desselben Fachs an einem anderen Ort, oder sie gehören zu einer Abteilung mit mehreren Standorten.
* **Nicht entlassen und die Tagesklinik schließt:** Dann muss die Partner- oder Mutterabteilung die Betreuung sicherstellen.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** §§ 2a und 2c gelten in dieser Fassung seit 16. Jänner 2019, § 2b seit 1. Jänner 2024. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §2a`, `§2b` und `§2c`. Die wenigen Treffer betreffen die Ausbildung von Ärzten und den verbindlichen Plan, nicht die Fragen dieses Moduls.

## Zweifel

* **Verweis auf Abs 4:** § 2a Abs 1 lit b und Abs 5 verweisen auf Abs 4, der aufgehoben ist. Das Modell lässt den Verweis ohne Wirkung.
* **„Vorrangig“ bei der Psychosomatik:** Die Departments sollen vorrangig in bestimmten Abteilungen eingerichtet werden. Ob eine andere Abteilung zulässig ist, ist `offen`.
* **Gynäkologie als Fachschwerpunkt:** nur in Ausnahmefällen, wenn die nächste Abteilung unzulänglich erreichbar ist. Das ist eine Eingabe.
* **Anbindung an der eigenen Zweigstelle:** Die Partnerabteilung muss in einer „anderen Krankenanstalt“ sein, die Mutterabteilung kann auch „an einem anderen Krankenanstaltenstandort“ sein. Das Modell liest das wörtlich: Ein anderer Standort desselben Hauses genügt nur für die Mutterabteilung.
* **Anrechnung ambulanter Plätze:** höchstens „bis zur Hälfte“. Das Modell verlangt, dass mindestens die Hälfte der gezählten Plätze echte Betten sind. An der Obergrenze von 14 zählt es nur die echten Betten.

## Nicht modelliert

* @nicht-modelliert 10010285/p2a/abs1/lita/satz4: Konsiliarärzte in Standardkrankenanstalten.
* @nicht-modelliert 10010285/p2a/abs1/litb/s1/satz2: Konsiliarärzte, Apotheke, Pathologie und Labor in Schwerpunktkrankenanstalten.
* @nicht-modelliert 10010285/p2a/abs3/satz1: Einleitung und Hinweis auf aufgehobenen Absatz.
* @nicht-modelliert 10010285/p2a/abs5/satz1: Einleitung, Ermächtigung der Länder.
* @nicht-modelliert 10010285/p2a/abs5/z1/satz1: Hinweis auf aufgehobenen Buchstaben.
* @nicht-modelliert 10010285/p2a/abs5/z1/s1: Hinweis auf aufgehobenen Buchstaben.
* @nicht-modelliert 10010285/p2b/abs2/satz1: Einleitung.
* @nicht-modelliert 10010285/p2b/abs2/z3/satz2: Leistungsangebot der Wochenkliniken.
* @nicht-modelliert 10010285/p2b/abs2/z3/satz6: abweichende Regeln für Feiertage in der Anstaltsordnung.
* @nicht-modelliert 10010285/p2b/abs2/z4/satz1: Leistungsangebot und Standort der Tageskliniken.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2a, 2b, 2c KAKuG: Standard- und Schwerpunktspital, Departments, Fachschwerpunkte, Tageskliniken, Referenzzentren | `kleines_spital_braucht_innere_medizin`, `schwerpunktspital_zehn_abteilungen`, `anbindung_an_andere_abteilung`, `tagesklinik_schliesst`

namespace AustrianLawLean.KAKuG.Versorgungsstufen

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Medizinische Fächer, soweit §§ 2a und 2b sie nennen. -/
inductive Fach where
  | augen
  | chirurgie
  | frauenheilkundeUndGeburtshilfe
  | hno
  | innereMedizin
  | kinderheilkunde
  | neurologie
  | orthopaedieUndTraumatologie
  | psychiatrie
  | urologie
  /-- Mund-, Kiefer- und Gesichtschirurgie. -/
  | kieferchirurgie
  /-- Plastische, Ästhetische und Rekonstruktive Chirurgie. -/
  | plastischeChirurgie
  | hautkrankheiten
  | kinderpsychiatrie
  | anderes
  deriving DecidableEq, Repr

/-- Stufe des Hauses. -/
inductive Stufe where
  | standard
  | schwerpunkt
  | zentral
  deriving DecidableEq, Repr

/-- Was ein kleines Spital hat. -/
structure Standardspital where
  abteilungen : List Fach
  /-- Ambulante Grundversorgung für chirurgische oder unfallchirurgische Akutfälle im eigenen Haus. -/
  akutversorgungSelbst : Bool
  /-- Diese Versorgung leistet eine zentrale ambulante Erstversorgung oder ein geeigneter anderer Anbieter in vertretbarer Entfernung im selben Einzugsbereich, und das Landesgesetz lässt das zu. -/
  akutversorgungDurchAndereErlaubt : Wertung
  /-- Einrichtungen für Anästhesie, Röntgen und Obduktionen, betreut von Fachärzten. -/
  anaesthesieRoentgenObduktion : Bool
  deriving DecidableEq, Repr

/-- § 2a Abs 1 lit a und Abs 3 Z 2: Hat das Haus, was eine Standardkrankenanstalt mindestens braucht? Konsiliarärzte prüft die Funktion nicht.
    * @key 10010285/p2a/abs1/satz1
    * @key 10010285/p2a/abs1/lita/satz1
    * @key 10010285/p2a/abs1/lita/satz2
    * @key 10010285/p2a/abs1/lita/satz3
    * @key 10010285/p2a/abs3/z2 -/
def standardErfuellt (s : Standardspital) : Wertung :=
  und (ofBool (decide (2 ≤ s.abteilungen.eraseDups.length) && s.abteilungen.contains .innereMedizin && s.anaesthesieRoentgenObduktion))
    (oder (ofBool s.akutversorgungSelbst) s.akutversorgungDurchAndereErlaubt)

/-- § 2a Abs 1 lit b: Abteilungen, die eine Schwerpunktkrankenanstalt mindestens braucht.
    * @key 10010285/p2a/abs1/litb/satz1
    * @key 10010285/p2a/abs1/litb/z1
    * @key 10010285/p2a/abs1/litb/z2
    * @key 10010285/p2a/abs1/litb/z3
    * @key 10010285/p2a/abs1/litb/z4
    * @key 10010285/p2a/abs1/litb/z5
    * @key 10010285/p2a/abs1/litb/z6
    * @key 10010285/p2a/abs1/litb/z7
    * @key 10010285/p2a/abs1/litb/z8
    * @key 10010285/p2a/abs1/litb/z9
    * @key 10010285/p2a/abs1/litb/z10 -/
def pflichtabteilungen : List Fach :=
  [.augen, .chirurgie, .frauenheilkundeUndGeburtshilfe, .hno, .innereMedizin, .kinderheilkunde, .neurologie, .orthopaedieUndTraumatologie, .psychiatrie, .urologie]

/-- § 2a Abs 3 Z 3: Darf eine vorgesehene Abteilung oder Einrichtung fehlen? `landErlaubt`: Das Landesgesetz sieht das vor. `anderesSpitalHatSie`: Ein anderes Spital im Einzugsbereich hat sie in der nötigen Stufe und erfüllt die Anforderungen.
    * @key 10010285/p2a/abs3/z3 -/
def darfFehlen (landErlaubt : Bool) (anderesSpitalHatSie zusaetzlicherBedarf : Wertung) : Wertung :=
  und (ofBool landErlaubt) (und anderesSpitalHatSie (nicht zusaetzlicherBedarf))

/-- Was ein Schwerpunktspital hat. -/
structure Schwerpunktspital where
  abteilungen : List Fach
  /-- Für jede fehlende Abteilung: Ergebnis von `darfFehlen`, oder `fachschwerpunktStattAbteilung`, wenn es für das Fach einen zulässigen Fachschwerpunkt gibt. -/
  fehlendeErlaubt : Fach → Wertung
  /-- Einrichtungen für Anästhesie, Hämodialyse, Strahlendiagnostik und -therapie, Nuklearmedizin, physikalische Medizin und Intensivpflege, auch für Neugeborene und Kinder, betreut von Fachärzten. `ja`, wenn alle da sind. Fehlen welche, das Ergebnis von `darfFehlen` für sie. -/
  einrichtungen : Wertung
  /-- Mund-, Kiefer- und Gesichtschirurgie ist nach dem Bedarf durch eigene Einrichtungen oder Konsiliarärzte betreut. -/
  kieferchirurgieBetreut : Wertung

/-- § 2a Abs 1 lit b und Abs 3 Z 3: Hat das Haus diese Abteilungen und Einrichtungen? Konsiliarärzte, Apotheke, Pathologie und Labor prüft die Funktion nicht.
    * @key 10010285/p2a/abs1/litb/s1/satz1 -/
def schwerpunktErfuellt (s : Schwerpunktspital) : Wertung :=
  pflichtabteilungen.foldr (fun f w => und (if s.abteilungen.contains f then .ja else s.fehlendeErlaubt f) w)
    (und s.einrichtungen s.kieferchirurgieBetreut)

/-- § 2a Abs 1 lit c und Abs 2: Ist es eine Zentralkrankenanstalt? `medizinuni`: Das Haus dient ganz oder teilweise der Forschung und Lehre einer Medizinischen Universität. `allesSpezialisierte`: Es hat grundsätzlich alle spezialisierten Einrichtungen nach dem Stand der Wissenschaft.
    * @key 10010285/p2a/abs1/litc
    * @key 10010285/p2a/abs2 -/
def zentral (medizinuni : Bool) (allesSpezialisierte : Wertung) : Wertung := oder (ofBool medizinuni) allesSpezialisierte

/-- § 2a Abs 3 Z 1: Zählen Abteilungen an einem anderen Ort mit? `landErlaubt`: Das Landesgesetz sieht das vor. `verbunden`: Sie sind funktionell und organisatorisch verbunden. `umfangPasst`: Sie versorgen in dem Umfang, der zur Stufe des Hauses gehört. `imAusland`, `genehmigt`: Im Ausland braucht es die Genehmigung nach § 3d.
    * @key 10010285/p2a/abs3/z1 -/
def andererOrtZaehlt (landErlaubt : Bool) (verbunden umfangPasst : Wertung) (imAusland genehmigt : Bool) : Wertung :=
  und (ofBool (landErlaubt && (!imAusland || genehmigt))) (und verbunden umfangPasst)

/-- Art eines Departments (§ 2a Abs 5 Z 1). -/
inductive Department where
  | akutgeriatrie
  /-- Remobilisation und Nachsorge. -/
  | remobilisation
  | psychosomatik
  | kinderpsychosomatik
  deriving DecidableEq, Repr

/-- Kleinere Einheiten, die es neben oder statt Abteilungen gibt. -/
inductive Einheit where
  | department (art : Department)
  | fachschwerpunkt (fach : Fach)
  /-- Dislozierte Wochenklinik. -/
  | wochenklinik
  /-- Dislozierte Tagesklinik. -/
  | tagesklinik
  deriving DecidableEq, Repr

/-- § 2a Abs 5 Z 1: In welchen Abteilungen darf ein Department eingerichtet werden, wenn das Landesgesetz Departments vorsieht? `landNenntFach`: Das Landesgesetz lässt für Remobilisation und Nachsorge dieses weitere Fach zu.
    * @key 10010285/p2a/abs5/z1/litb
    * @key 10010285/p2a/abs5/z1/litc
    * @key 10010285/p2a/abs5/z1/lite
    * @key 10010285/p2a/abs5/z1/litf -/
def departmentIn (d : Department) (abteilung : Fach) (landNenntFach : Bool) : Wertung :=
  match d with
  | .akutgeriatrie => ofBool (abteilung = .innereMedizin || abteilung = .neurologie)
  | .remobilisation => ofBool (abteilung = .innereMedizin || abteilung = .orthopaedieUndTraumatologie || landNenntFach)
  | .psychosomatik => if abteilung = .psychiatrie || abteilung = .innereMedizin then .ja else .offen
  | .kinderpsychosomatik => if abteilung = .kinderheilkunde || abteilung = .kinderpsychiatrie then .ja else .offen

/-- § 2a Abs 5 Z 2: Darf es für dieses Fach einen Fachschwerpunkt geben, wenn das Landesgesetz Fachschwerpunkte vorsieht? `standardspital`: Das Haus ist eine Standardkrankenanstalt. `schlechtErreichbar`: Ausnahmefall, weil die nächste Abteilung für Gynäkologie und Geburtshilfe unzulänglich erreichbar ist.
    * @key 10010285/p2a/abs5/z2 -/
def fachschwerpunktFuer (f : Fach) (standardspital : Bool) (schlechtErreichbar : Wertung) : Wertung :=
  match f with
  | .augen | .hno | .kieferchirurgie | .orthopaedieUndTraumatologie | .plastischeChirurgie | .hautkrankheiten | .urologie => .ja
  | .chirurgie | .kinderheilkunde => ofBool standardspital
  | .frauenheilkundeUndGeburtshilfe => und (ofBool standardspital) schlechtErreichbar
  | .innereMedizin | .neurologie | .psychiatrie | .kinderpsychiatrie | .anderes => .nein

/-- § 2b Abs 2 Z 2 Satz 7: Darf ein Fachschwerpunkt, den das Landesgesetz vorsieht, eine vorgeschriebene Abteilung ersetzen? In Standardkrankenanstalten gibt es ihn nur „in Ergänzung“. Zentralkrankenanstalten nennt der Satz nicht.
    * @key 10010285/p2b/abs2/z2/satz7 -/
def fachschwerpunktStattAbteilung : Stufe → Wertung
  | .standard => .nein
  | .schwerpunkt => .ja
  | .zentral => .offen

/-- § 2a Abs 5 letzter Satz: Darf die kleinere Einheit eingerichtet werden, was den Grund angeht? Vorausgesetzt ist, dass das Landesgesetz sie vorsieht. `begruendeterAusnahmefall`: etwa eine Versorgungslücke am Land. `abteilungNichtWirtschaftlich`: Eine ganze Abteilung wäre zu wenig ausgelastet. Für Psychosomatik gilt die Einschränkung nicht.
    * @key 10010285/p2a/abs5/z3
    * @key 10010285/p2a/abs5/z4
    * @key 10010285/p2a/abs5/s1 -/
def grundGenuegt (e : Einheit) (begruendeterAusnahmefall abteilungNichtWirtschaftlich : Wertung) : Wertung :=
  match e with
  | .department .psychosomatik | .department .kinderpsychosomatik => .ja
  | _ => und begruendeterAusnahmefall abteilungNichtWirtschaftlich

/-- § 2b Abs 2 Z 1 und 2: Passt die Zahl der Betten? `ambulant`: ambulante Betreuungsplätze, die höchstens zur Hälfte zählen. `none`: Für Wochen- und Tageskliniken nennt das Gesetz keine Zahl.
    * @key 10010285/p2b/abs2/z1/satz1
    * @key 10010285/p2b/abs2/z1/satz2
    * @key 10010285/p2b/abs2/z2/satz1
    * @key 10010285/p2b/abs2/z2/satz2 -/
def bettenzahlPasst (betten ambulant : Nat) : Einheit → Option Bool
  | .department .akutgeriatrie | .department .remobilisation => some (decide (15 ≤ betten + min ambulant betten))
  | .department .psychosomatik | .department .kinderpsychosomatik => some (decide (12 ≤ betten + min ambulant betten))
  | .fachschwerpunkt _ => some (decide (8 ≤ betten + min ambulant betten) && decide (betten ≤ 14))
  | .wochenklinik | .tagesklinik => none

/-- § 2b Abs 2 Z 1 Satz 3 und Z 2 Satz 6: Wie viele Ärzte braucht die Einheit mindestens? Beim Department Fachärzte oder entsprechend qualifizierte Allgemeinmediziner, beim Fachschwerpunkt Fachärzte des Fachs. `none`: Das Gesetz nennt hier keine Zahl.
    * @key 10010285/p2b/abs2/z2/satz6 -/
def mindestensAerzte : Einheit → Option Nat
  | .department _ => some 3
  | .fachschwerpunkt _ => some 2
  | .wochenklinik | .tagesklinik => none

/-- § 2b Abs 1 und Abs 2: Darf die Einheit zeitweise geschlossen sein, etwa in der Nacht oder am Wochenende? `none` steht für eine volle Abteilung.
    * @key 10010285/p2b/abs1
    * @key 10010285/p2b/abs2/z1/satz3
    * @key 10010285/p2b/abs2/z2/satz3
    * @key 10010285/p2b/abs2/z3/satz1
    * @key 10010285/p2b/abs2/z3/satz4
    * @key 10010285/p2b/abs2/z4/satz2 -/
def darfZeitweiseSchliessen : Option Einheit → Bool
  | none | some (.department _) => false
  | some (.fachschwerpunkt _) | some .wochenklinik | some .tagesklinik => true

/-- Zu welcher Zeit jemand ärztliche Hilfe braucht. -/
inductive Zeit where
  | oeffnungszeit
  /-- Betriebszeit außerhalb der Öffnungszeit. -/
  | nurBetriebszeit
  /-- Weder Öffnungs- noch Betriebszeit. -/
  | geschlossen
  deriving DecidableEq, Repr

/-- Wer sich dann mindestens kümmern muss. -/
inductive Versorgung where
  /-- Ärzte vor Ort in der Einheit. -/
  | vorOrt
  | rufbereitschaft
  /-- Partner- oder Mutterabteilung in einem anderen Haus. -/
  | andereAbteilung
  deriving DecidableEq, Repr

/-- § 2b Abs 2 Z 2 bis 4: Wer betreut Patienten eines Fachschwerpunkts, einer Wochen- oder Tagesklinik, die noch nicht entlassen sind?
    * @key 10010285/p2b/abs2/z2/satz4
    * @key 10010285/p2b/abs2/z2/satz5
    * @key 10010285/p2b/abs2/z3/satz5
    * @key 10010285/p2b/abs2/z3/satz7
    * @key 10010285/p2b/abs2/z4/satz3
    * @key 10010285/p2b/abs2/z4/satz4 -/
def betreuungNochNichtEntlassener : Zeit → Versorgung
  | .oeffnungszeit => .vorOrt
  | .nurBetriebszeit => .rufbereitschaft
  | .geschlossen => .andereAbteilung

/-- § 2b Abs 2 Z 3 Satz 3 und Z 4 Satz 5: Darf es in einem Haus dieser Stufe eine dislozierte Wochen- oder Tagesklinik geben, wenn das Landesgesetz sie vorsieht? Bei der Wochenklinik sagt das Gesetz „nur“, bei der Tagesklinik nicht.
    * @key 10010285/p2b/abs2/z3/satz3
    * @key 10010285/p2b/abs2/z4/satz5 -/
def klinikInStufe (tagesklinik : Bool) : Stufe → Wertung
  | .standard | .schwerpunkt => .ja
  | .zentral => if tagesklinik then .offen else .nein

/-- Wo die Abteilung liegt, an die eine kleinere Einheit angebunden ist. -/
inductive Ort where
  | gleicherStandort
  /-- Anderer Standort derselben Krankenanstalt. -/
  | andererStandort
  | andereKrankenanstalt
  deriving DecidableEq, Repr

/-- Was eine Abteilung mit mehreren Standorten unter gemeinsamer Leitung braucht (§ 2b Abs 4). -/
structure MehrereStandorte where
  /-- Am Standort der höchsten Versorgungsstufe besteht eine volle Abteilung. -/
  volleAbteilungAmHoechstenStandort : Bool
  /-- Die Einheiten an den anderen Standorten sind Abteilungen oder erfüllen die Regeln für kleinere Einheiten. -/
  andereStandortePassen : Wertung
  /-- Der regionale Strukturplan (RSG) weist die Standorte mit ihren Einheiten ausdrücklich aus. -/
  imStrukturplan : Bool
  /-- Die Leistungen jedes Standorts sind wie in der Leistungsmatrix des Bundesplans (ÖSG) festgelegt. -/
  leistungenFestgelegt : Bool
  /-- Die Kriterien für Vorhaltung und Betrieb sind an allen Standorten erfüllt. -/
  kriterienErfuellt : Wertung
  /-- Die Versorgungsstufe jedes Standorts ist festgelegt und ihre Vorgaben sind eingehalten (§ 3 Abs 3a). -/
  stufeJeStandort : Wertung
  /-- Leistungen höherer Stufen gibt es ausnahmslos nur an Standorten dieser Stufe. -/
  hoehereLeistungenVorbehalten : Wertung
  deriving DecidableEq, Repr

/-- § 2b Abs 4: Darf die Abteilung an mehreren Standorten unter gemeinsamer Leitung geführt werden?
    * @key 10010285/p2b/abs4 -/
def mehrereStandorteZulaessig (m : MehrereStandorte) : Wertung :=
  und (ofBool (m.volleAbteilungAmHoechstenStandort && m.imStrukturplan && m.leistungenFestgelegt)) <|
  und m.andereStandortePassen <| und m.kriterienErfuellt <| und m.stufeJeStandort m.hoehereLeistungenVorbehalten

/-- Wie ein Fachschwerpunkt, eine Wochen- oder eine Tagesklinik geführt wird. -/
inductive Fuehrung where
  /-- Eigenständig mit Partnerabteilung. `angebunden`: Die Anbindung umfasst Qualitätssicherung, Komplikationen, Nachsorge und ärztliche Ausbildung. -/
  | eigenstaendig (partner : Ort) (gleichesFach : Bool) (angebunden : Wertung)
  /-- Satellit. `versorgt`: Die Mutterabteilung leistet die ärztliche Versorgung. -/
  | satellit (mutter : Ort) (gleichesFach versorgt : Bool)
  /-- Teil einer Abteilung mit mehreren Standorten. -/
  | mehrereStandorte (m : MehrereStandorte)
  deriving DecidableEq, Repr

/-- § 2b Abs 3: Ist diese Führung für einen Fachschwerpunkt, eine Wochen- oder eine Tagesklinik zulässig? Departments nennt der Absatz nicht.
    * @key 10010285/p2b/abs3 -/
def fuehrungZulaessig : Fuehrung → Wertung
  | .eigenstaendig partner gleichesFach angebunden => und (ofBool (decide (partner = .andereKrankenanstalt) && gleichesFach)) angebunden
  | .satellit mutter gleichesFach versorgt => ofBool (decide (mutter ≠ .gleicherStandort) && gleichesFach && versorgt)
  | .mehrereStandorte m => mehrereStandorteZulaessig m

/-- Bereiche, für die es Referenzzentren geben kann, zusammengefasst nach den Altersgrenzen. -/
inductive Bereich where
  /-- Krebsbehandlung und Stammzelltransplantation. -/
  | krebsOderStammzellen
  /-- Herzchirurgie, Verletzungen, Transplantationschirurgie, interventionelle Kardiologie. -/
  | herzTraumaTransplantation
  deriving DecidableEq, Repr

/-- § 2c: Gehört eine Person dieses Alters in das Referenzzentrum für Erwachsene (`false`) oder für Kinder (`true`)? Bei Krebs und Stammzellen überschneiden sich die Grenzen.
    * @key 10010285/p2c -/
def referenzzentrum (fuerKinder : Bool) (b : Bereich) (alter : Nat) : Bool :=
  if !fuerKinder then decide (14 ≤ alter)
  else match b with
    | .krebsOderStammzellen => decide (alter < 18)
    | .herzTraumaTransplantation => decide (alter < 14)

/-- **Kleines Spital:** Ohne Innere Medizin oder mit nur einer Abteilung ist es keine Standardkrankenanstalt. Die Versorgung von Verletzten darf auch ein Partner übernehmen, wenn das Land es zulässt. -/
theorem kleines_spital_braucht_innere_medizin :
    standardErfuellt ⟨[.innereMedizin, .chirurgie], true, .nein, true⟩ = .ja ∧ standardErfuellt ⟨[.kinderheilkunde, .chirurgie], true, .nein, true⟩ = .nein ∧ standardErfuellt ⟨[.innereMedizin], true, .nein, true⟩ = .nein ∧ standardErfuellt ⟨[.innereMedizin, .innereMedizin], true, .nein, true⟩ = .nein ∧
    standardErfuellt ⟨[.innereMedizin, .chirurgie], false, .ja, true⟩ = .ja ∧ standardErfuellt ⟨[.innereMedizin, .chirurgie], false, .nein, true⟩ = .nein ∧ standardErfuellt ⟨[.innereMedizin, .chirurgie], true, .ja, false⟩ = .nein := by decide

/-- **Schwerpunktspital:** zehn Abteilungen. Fehlt eine, muss das Land es erlauben, ein anderes Spital der Region sie haben und kein zusätzlicher Bedarf bestehen. -/
theorem schwerpunktspital_zehn_abteilungen :
    pflichtabteilungen.length = 10 ∧ schwerpunktErfuellt ⟨pflichtabteilungen, fun _ => .nein, .ja, .ja⟩ = .ja ∧
    schwerpunktErfuellt ⟨pflichtabteilungen.erase .augen, fun _ => darfFehlen true .ja .nein, .ja, .ja⟩ = .ja ∧ schwerpunktErfuellt ⟨pflichtabteilungen.erase .augen, fun _ => darfFehlen false .ja .nein, .ja, .ja⟩ = .nein ∧
    darfFehlen true .nein .nein = .nein ∧ darfFehlen true .ja .ja = .nein ∧ schwerpunktErfuellt ⟨pflichtabteilungen, fun _ => .nein, .nein, .ja⟩ = .nein ∧ schwerpunktErfuellt ⟨pflichtabteilungen, fun _ => .nein, .ja, .nein⟩ = .nein := by decide

/-- **Fehlende Einrichtung, etwa für Dialyse:** Auch sie darf fehlen, wenn das Land es erlaubt, ein anderes Spital der Region sie hat und kein zusätzlicher Bedarf besteht. -/
theorem einrichtung_darf_fehlen :
    schwerpunktErfuellt ⟨pflichtabteilungen, fun _ => .nein, darfFehlen true .ja .nein, .ja⟩ = .ja ∧ schwerpunktErfuellt ⟨pflichtabteilungen, fun _ => .nein, darfFehlen false .ja .nein, .ja⟩ = .nein ∧ schwerpunktErfuellt ⟨pflichtabteilungen, fun _ => .nein, darfFehlen true .offen .nein, .ja⟩ = .offen := by decide

/-- **Jede der zehn zählt:** Fehlt auch nur eine ohne Erlaubnis, reicht es nicht. -/
theorem jede_pflichtabteilung_zaehlt :
    pflichtabteilungen.all (fun f => schwerpunktErfuellt ⟨pflichtabteilungen.erase f, fun _ => .nein, .ja, .ja⟩ == .nein) = true := by decide

/-- **Nicht vorgeschrieben:** Hautabteilung, Kinderpsychiatrie oder Plastische Chirurgie muss ein Schwerpunktspital nicht als Abteilung haben. -/
theorem nicht_vorgeschriebene_abteilungen :
    [Fach.kieferchirurgie, .plastischeChirurgie, .hautkrankheiten, .kinderpsychiatrie, .anderes].all (fun f => !pflichtabteilungen.contains f) = true := by decide

/-- **Universitätsklinik:** Sie ist immer eine Zentralkrankenanstalt. -/
theorem uniklinik_ist_zentral : zentral true .nein = .ja ∧ zentral false .ja = .ja ∧ zentral false .nein = .nein := by decide

/-- **Abteilung an einem anderen Ort:** Sie zählt mit, wenn das Land es erlaubt und sie verbunden ist. Im Ausland braucht sie eine Genehmigung. -/
theorem abteilung_an_anderem_ort :
    andererOrtZaehlt true .ja .ja false false = .ja ∧ andererOrtZaehlt false .ja .ja false false = .nein ∧ andererOrtZaehlt true .nein .ja false false = .nein ∧ andererOrtZaehlt true .ja .nein false false = .nein ∧ andererOrtZaehlt true .ja .ja true false = .nein ∧ andererOrtZaehlt true .ja .ja true true = .ja := by decide

/-- **Department:** Für jedes nennt das Gesetz die passenden Abteilungen. Bei der Psychosomatik ist die Liste nicht abschließend. -/
theorem department_in_passender_abteilung :
    departmentIn .akutgeriatrie .innereMedizin false = .ja ∧ departmentIn .akutgeriatrie .neurologie false = .ja ∧ departmentIn .akutgeriatrie .chirurgie true = .nein ∧
    departmentIn .remobilisation .innereMedizin false = .ja ∧ departmentIn .remobilisation .orthopaedieUndTraumatologie false = .ja ∧ departmentIn .remobilisation .neurologie false = .nein ∧ departmentIn .remobilisation .neurologie true = .ja ∧
    departmentIn .psychosomatik .psychiatrie false = .ja ∧ departmentIn .psychosomatik .innereMedizin false = .ja ∧ departmentIn .psychosomatik .neurologie false = .offen ∧
    departmentIn .kinderpsychosomatik .kinderheilkunde false = .ja ∧ departmentIn .kinderpsychosomatik .kinderpsychiatrie false = .ja ∧ departmentIn .kinderpsychosomatik .psychiatrie false = .offen := by decide

/-- **Fachschwerpunkt:** Augen, HNO oder Urologie gehen in jedem Standard- oder Schwerpunktspital, Chirurgie und Kinderheilkunde nur im kleinen. Geburtshilfe geht nur im kleinen und nur, wenn die nächste Abteilung schlecht erreichbar ist. -/
theorem fachschwerpunkt_geburtshilfe_nur_ausnahme :
    [Fach.augen, .hno, .kieferchirurgie, .orthopaedieUndTraumatologie, .plastischeChirurgie, .hautkrankheiten, .urologie].all (fun f => fachschwerpunktFuer f false .nein == .ja) = true ∧
    [Fach.innereMedizin, .neurologie, .psychiatrie, .kinderpsychiatrie, .anderes].all (fun f => fachschwerpunktFuer f true .ja == .nein) = true ∧
    [Fach.chirurgie, .kinderheilkunde].all (fun f => fachschwerpunktFuer f true .nein == .ja && fachschwerpunktFuer f false .ja == .nein) = true ∧
    fachschwerpunktFuer .frauenheilkundeUndGeburtshilfe true .ja = .ja ∧ fachschwerpunktFuer .frauenheilkundeUndGeburtshilfe true .nein = .nein ∧ fachschwerpunktFuer .frauenheilkundeUndGeburtshilfe false .ja = .nein := by decide

/-- **Fachschwerpunkt statt Abteilung:** Das geht im Schwerpunktspital, im kleinen Spital nicht. -/
theorem fachschwerpunkt_statt_abteilung :
    fachschwerpunktStattAbteilung .schwerpunkt = .ja ∧ fachschwerpunktStattAbteilung .standard = .nein ∧ fachschwerpunktStattAbteilung .zentral = .offen ∧
    schwerpunktErfuellt ⟨pflichtabteilungen.erase .augen, fun f => if f = .augen then fachschwerpunktStattAbteilung .schwerpunkt else .nein, .ja, .ja⟩ = .ja := by decide

/-- **Kleinere Einheit nur als Ausnahme:** Sie braucht einen Grund, und eine volle Abteilung darf sich nicht rechnen. Für Psychosomatik gilt das nicht. -/
theorem kleine_einheit_nur_als_ausnahme :
    grundGenuegt .tagesklinik .ja .ja = .ja ∧ grundGenuegt .tagesklinik .nein .ja = .nein ∧ grundGenuegt .wochenklinik .ja .nein = .nein ∧ grundGenuegt (.department .akutgeriatrie) .nein .ja = .nein ∧ grundGenuegt (.department .psychosomatik) .nein .nein = .ja ∧ grundGenuegt (.department .kinderpsychosomatik) .nein .nein = .ja := by decide

/-- **Betten und Ärzte:** Ein Department braucht 15 Betten, für Psychosomatik 12, und drei Ärzte. Ein Fachschwerpunkt hat acht bis 14 Betten und mindestens zwei Fachärzte. Ambulante Plätze zählen höchstens zur Hälfte. -/
theorem betten_und_aerzte :
    bettenzahlPasst 15 0 (.department .akutgeriatrie) = some true ∧ bettenzahlPasst 14 0 (.department .remobilisation) = some false ∧ bettenzahlPasst 8 7 (.department .akutgeriatrie) = some true ∧ bettenzahlPasst 7 20 (.department .remobilisation) = some false ∧ bettenzahlPasst 8 7 (.department .remobilisation) = some true ∧
    bettenzahlPasst 12 0 (.department .psychosomatik) = some true ∧ bettenzahlPasst 6 6 (.department .kinderpsychosomatik) = some true ∧ bettenzahlPasst 5 9 (.department .psychosomatik) = some false ∧ bettenzahlPasst 11 0 (.department .kinderpsychosomatik) = some false ∧
    bettenzahlPasst 8 0 (.fachschwerpunkt .augen) = some true ∧ bettenzahlPasst 7 0 (.fachschwerpunkt .augen) = some false ∧ bettenzahlPasst 4 4 (.fachschwerpunkt .augen) = some true ∧ bettenzahlPasst 3 9 (.fachschwerpunkt .augen) = some false ∧ bettenzahlPasst 14 0 (.fachschwerpunkt .augen) = some true ∧ bettenzahlPasst 15 0 (.fachschwerpunkt .augen) = some false ∧
    bettenzahlPasst 1 0 .tagesklinik = none ∧ mindestensAerzte (.department .psychosomatik) = some 3 ∧ mindestensAerzte (.fachschwerpunkt .hno) = some 2 ∧ mindestensAerzte .wochenklinik = none := by decide

/-- **Tagesklinik schließt am Abend:** Wer noch nicht entlassen ist, wird weiter betreut, zuerst in Rufbereitschaft, danach durch die Partner- oder Mutterabteilung. Volle Abteilungen und Departments dürfen nicht schließen. -/
theorem tagesklinik_schliesst :
    darfZeitweiseSchliessen (some .tagesklinik) = true ∧ darfZeitweiseSchliessen (some .wochenklinik) = true ∧ darfZeitweiseSchliessen (some (.fachschwerpunkt .augen)) = true ∧ darfZeitweiseSchliessen none = false ∧ darfZeitweiseSchliessen (some (.department .akutgeriatrie)) = false ∧
    betreuungNochNichtEntlassener .oeffnungszeit = .vorOrt ∧ betreuungNochNichtEntlassener .nurBetriebszeit = .rufbereitschaft ∧ betreuungNochNichtEntlassener .geschlossen = .andereAbteilung := by decide

/-- Alle Voraussetzungen des § 2b Abs 4 sind erfüllt. -/
def musterStandorte : MehrereStandorte := ⟨true, .ja, true, true, .ja, .ja, .ja⟩

/-- **Eine Abteilung, mehrere Standorte:** Jede Voraussetzung muss erfüllt sein. -/
theorem mehrere_standorte_jede_voraussetzung :
    mehrereStandorteZulaessig musterStandorte = .ja ∧
    [{ musterStandorte with volleAbteilungAmHoechstenStandort := false }, { musterStandorte with andereStandortePassen := .nein }, { musterStandorte with imStrukturplan := false }, { musterStandorte with leistungenFestgelegt := false },
      { musterStandorte with kriterienErfuellt := .nein }, { musterStandorte with stufeJeStandort := .nein }, { musterStandorte with hoehereLeistungenVorbehalten := .nein }].map mehrereStandorteZulaessig = List.replicate 7 .nein := by decide

/-- **Anbindung einer Tagesklinik:** Die Partnerabteilung muss in einer anderen Krankenanstalt sein. Für die Mutterabteilung eines Satelliten genügt ein anderer Standort desselben Hauses. Das Fach muss immer dasselbe sein. -/
theorem anbindung_an_andere_abteilung :
    fuehrungZulaessig (.eigenstaendig .andereKrankenanstalt true .ja) = .ja ∧ fuehrungZulaessig (.eigenstaendig .andererStandort true .ja) = .nein ∧ fuehrungZulaessig (.eigenstaendig .andereKrankenanstalt false .ja) = .nein ∧ fuehrungZulaessig (.eigenstaendig .andereKrankenanstalt true .nein) = .nein ∧
    fuehrungZulaessig (.satellit .andereKrankenanstalt true true) = .ja ∧ fuehrungZulaessig (.satellit .andererStandort true true) = .ja ∧ fuehrungZulaessig (.satellit .gleicherStandort true true) = .nein ∧ fuehrungZulaessig (.satellit .andererStandort false true) = .nein ∧ fuehrungZulaessig (.satellit .andererStandort true false) = .nein ∧
    fuehrungZulaessig (.mehrereStandorte musterStandorte) = .ja ∧ fuehrungZulaessig (.mehrereStandorte { musterStandorte with imStrukturplan := false }) = .nein := by decide

/-- **Wo es Wochen- und Tageskliniken gibt:** in Standard- und Schwerpunktspitälern. -/
theorem wochenklinik_nicht_im_zentralspital :
    klinikInStufe false .standard = .ja ∧ klinikInStufe true .schwerpunkt = .ja ∧ klinikInStufe false .zentral = .nein ∧ klinikInStufe true .zentral = .offen := by decide

/-- **Jugendliche von 14 bis 17:** Bei Krebs und Stammzelltransplantationen kommen beide Referenzzentren in Frage. Bei Herzchirurgie oder schweren Verletzungen ist es ab 14 das für Erwachsene. -/
theorem jugendliche_im_referenzzentrum :
    referenzzentrum false .krebsOderStammzellen 14 = true ∧ referenzzentrum true .krebsOderStammzellen 17 = true ∧ referenzzentrum true .krebsOderStammzellen 18 = false ∧ referenzzentrum false .krebsOderStammzellen 13 = false ∧
    referenzzentrum true .herzTraumaTransplantation 13 = true ∧ referenzzentrum true .herzTraumaTransplantation 14 = false ∧ referenzzentrum false .herzTraumaTransplantation 14 = true := by decide

end AustrianLawLean.KAKuG.Versorgungsstufen
