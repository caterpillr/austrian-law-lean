import AustrianLawLean.BDG.Freistellung
import AustrianLawLean.BDG.Mandat
import AustrianLawLean.BDG.Mandatsfreistellung
import AustrianLawLean.VBG.Karenz

/-!
# Vertragsbedienstete des Bundes: Pflegefreistellung, Mandate, Familienhospiz, Sicherheit, sonstige Rechte und Rehabilitationsbegleitung (§§ 29f bis 29n, 29p VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 29f (`NOR40249701`), § 29g (`NOR40249702`), § 29h (`NOR40031219`), § 29i (`NOR40031220`), § 29j (`NOR40212478`), § 29k (`NOR40206098`),
§ 29l (`NOR40249703`), § 29m (`NOR40265664`), § 29n (`NOR40109009`), § 29p (`NOR40265667`).
Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete); §§ 29g, 29h und 29k gelten für alle vertraglich
Bediensteten des Bundes, § 29i auch für Landesvertragslehrpersonen.

Vieles entspricht den §§ 76, 78a bis 78f BDG und wird aus `BDG.Freistellung`, `BDG.Mandat` und `BDG.Mandatsfreistellung` übernommen und am VBG-Text gelesen.

Zitate:
* **§ 29f Abs 3 Satz 1 VBG:** „Die Pflegefreistellung nach Abs. 1 darf im Kalenderjahr das Ausmaß der regelmäßigen Wochendienstzeit des Vertragsbediensteten nach § 48 Abs. 2 oder 6 BDG 1979 nicht übersteigen.“
* **§ 29k Abs 2 Satz 1 VBG:** „Der Vertragsbedienstete hat sowohl den Grund für die Maßnahme und deren Verlängerung als auch das Angehörigenverhältnis glaubhaft zu machen.“
* **§ 29p Abs 2 Satz 2 VBG:** „Im Fall der gleichzeitigen Inanspruchnahme der Dienstfreistellung darf deren Dauer insgesamt höchstens vier Wochen betragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Gericht Justiz, Rechtssätze): `ris.py judikatur "VBG §29f"` und `"VBG §29k"` je 0 Treffer. Die übrigen Paragraphen nicht
abgefragt; VwGH und VfGH nicht abgefragt.

## Annahmen

Wochen und Stunden in ganzen Einheiten. Meldefristen und die Vorlagefrist sind Handlungsfristen mit der zivilrechtlichen Verschiebung (Samstag, Sonntag, Feiertag);
für Beamte gilt im BDG die Verschiebung des AVG.
**Lesart:** Ob mehr als vier Wochen Rehabilitationsbegleitung bei nacheinander teilenden Eltern möglich sind, ist offen: Abs 1 gibt jeder Person bis zu vier
Wochen, Abs 2 Satz 3 spricht vom Teilen.

## Nicht modelliert

* Die Besoldungsfolgen nach §§ 12c, 12d, 12e GehG (§§ 29g Abs 7, 29h Abs 2, 29i Abs 1, 29k Abs 5): das Gehaltsgesetz ist nicht formalisiert.
* Die §§ 50c und 50d BDG für die teilweise Freistellung und die Herabsetzung (§§ 29j Abs 3, 29k Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29f bis 29n, 29p VBG (Pflegefreistellung, Mandate, Hospiz, Schutz, Rehabilitation) | `vbg_pflegefreistellung_hoechstens_zwei_wochen`

namespace AustrianLawLean.VBG.Freistellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)
open AustrianLawLean.BDG.Freistellung (Person Anlass Massnahme Recht)
open AustrianLawLean.BDG.Mandat (Gemeindefunktion Zweck)

/-! ## Pflegefreistellung (§ 29f) -/

/-- § 29f Abs 1 und 2 VBG: Anspruch bei nachgewiesener Verhinderung: Pflege naher Angehöriger oder Haushaltsmitglieder, Betreuung eines Kindes bei Ausfall der
    Betreuungsperson (§ 15d Abs 2 Z 1 bis 4 MSchG) oder Begleitung des Kindes unter zehn im Spital.
    @key p29f/abs1/satz1 @key p29f/abs1/z1 @key p29f/abs1/z2 @key p29f/abs1/z3 @key p29f/abs2 -/
def anlass (nachgewiesen : Bool) (a : Anlass) : Bool := BDG.Freistellung.anlassErfuellt nachgewiesen a

/-- § 29f Abs 4 Z 2 und Abs 9 VBG: Gibt es die zweite Woche? Erkranktes Kind im gemeinsamen Haushalt, unter zwölf oder mit erhöhter Familienbeihilfe; für das
    eigene, Wahl- oder Pflegekind auch ohne gemeinsamen Haushalt.
    @key p29f/abs4/z2 @key p29f/abs9 -/
def zweiteWoche (eigenesOderWahlPflege imHaushalt : Bool) (alter : Nat) (erhoehteFamilienbeihilfe : Bool) : Bool :=
  BDG.Freistellung.zweiteWocheKind eigenesOderWahlPflege imHaushalt alter erhoehteFamilienbeihilfe

/-- § 29f Abs 3, 4 und 8 VBG: noch zustehende Stunden im Kalenderjahr: eine Wochendienstzeit (bei Teilbeschäftigung entsprechend weniger: `wochenstunden` ist die
    eigene), eine zweite erst nach Verbrauch der ersten und bei erfüllter Voraussetzung; Urlaubsunterbrechungen nach § 27g Abs 6 zählen mit.
    @key p29f/abs3/satz1 @key p29f/abs3/satz2 @key p29f/abs4/satz1 @key p29f/abs4/z1 @key p29f/abs8 -/
def reststunden (wochenstunden verbraucht : Nat) (kindZweiteWoche : Bool) : Nat :=
  BDG.Freistellung.reststunden wochenstunden verbraucht kindZweiteWoche

/-- § 29f Abs 6 VBG: Umrechnung der verbrauchten Zeit bei geändertem Beschäftigungsausmaß (Bruch: Zähler, Nenner).
    @key p29f/abs6 -/
def umrechnung (verbraucht wochenAlt wochenNeu : Nat) : Nat × Nat := BDG.Freistellung.umrechnung verbraucht wochenAlt wochenNeu

/-- § 29f Abs 7 VBG: Ist die Pflegefreistellung erschöpft, darf zu einem Zweck des Abs 4 offener Urlaub ohne Vereinbarung angetreten werden.
    @key p29f/abs7 -/
def urlaubOhneVereinbarung (rest : Nat) (kindZweiteWoche : Bool) (urlaubsguthaben : Nat) : Bool :=
  BDG.Freistellung.urlaubOhneFestlegung rest kindZweiteWoche urlaubsguthaben

example : anlass true (.pflege .geschwister false) = true ∧ anlass true (.begleitung true 10) = false ∧ anlass false (.pflege .geschwister true) = false ∧
    zweiteWoche false true 11 false = true ∧ zweiteWoche true false 5 false = true ∧ zweiteWoche false false 5 false = false ∧
    zweiteWoche false true 15 true = true ∧ zweiteWoche false true 15 false = false ∧
    reststunden 40 0 false = 40 ∧ reststunden 40 40 true = 40 ∧ reststunden 40 40 false = 0 ∧ reststunden 30 60 true = 0 ∧
    umrechnung 20 40 20 = (400, 40) ∧ urlaubOhneVereinbarung 0 true 8 = true ∧ urlaubOhneVereinbarung 1 true 8 = false := by decide

/-- Befund: Auch mit krankem Kind höchstens zwei Wochen im Jahr (wenn nicht schon mehr verbraucht wurde). -/
theorem vbg_pflegefreistellung_hoechstens_zwei_wochen (w v : Nat) (k : Bool) : reststunden w v k + v ≤ 2 * w ∨ 2 * w < v :=
  BDG.Freistellung.bdg_pflegefreistellung_hoechstens_zwei_wochen w v k

/-! ## Gemeindemandate (§§ 29g, 29h) -/

/-- § 29g Abs 1 bis 3 und 5 VBG: Dienstfreistellung für vollbeschäftigte Bedienstete mit Gemeindemandat auf Ansuchen, wenn die Gebietskörperschaft Ersatz leistet
    oder anteilige Kürzung beantragt ist, Dienstplanerleichterungen und freie Zeit nicht genügen, keine Teilzeit nach MSchG oder VKG läuft und der Dienstbetrieb
    nicht erheblich beeinträchtigt wird.
    @key p29g/abs1/satz1 @key p29g/abs1/z1 @key p29g/abs1/z2 @key p29g/abs1/z3 @key p29g/abs1/z4 @key p29g/abs1/s1 @key p29g/abs2/satz1 @key p29g/abs2/z1 @key p29g/abs2/s1/satz1 @key p29g/abs2/s1/satz2 @key p29g/abs3 @key p29g/abs5 -/
def mandatsfreistellung (ansuchen vollbeschaeftigt ersatz kuerzung teilzeitMSchGVKG : Bool) (reichenAus beeintraechtigtBetrieb : Wertung) :
    Gewaehrung :=
  BDG.Mandat.dienstfreistellungMandat ansuchen ersatz kuerzung (!vollbeschaeftigt) teilzeitMSchGVKG reichenAus beeintraechtigtBetrieb

/-- § 29g Abs 2 Z 2 VBG: freie Zeit je Jahr höchstens 90, bei Bürgermeistern 180 Stunden.
    @key p29g/abs2/z2 -/
def freieZeitHoechstens (f : Gemeindefunktion) : Nat := BDG.Mandat.freieZeitHoechstens f

/-- § 29g Abs 4 VBG: Dienstfreistellung höchstens die halbe Wochendienstzeit, um die Stunden freier Zeit verkürzt, in vollen Stunden.
    @key p29g/abs4/satz1 @key p29g/abs4/satz2 @key p29g/abs4/satz3 -/
def freistellungHoechstens (wochenstunden freieZeitStunden : Nat) : Nat := BDG.Mandat.dienstfreistellungHoechstens wochenstunden freieZeitStunden

/-- § 29g Abs 5a VBG: Sollgrenzen im Monatsdurchschnitt des Halbjahrs (freie Zeit 8, Bürgermeister 16; Freistellung 78 Stunden).
    @key p29g/abs5a/satz1 @key p29g/abs5a/satz2 -/
def sollGrenzen (f : Gemeindefunktion) (frei freistellung : Nat) : Bool := BDG.Mandat.sollGrenzen f frei freistellung

/-- § 29g Abs 5a Satz 3 VBG: in einer Woche höchstens die Hälfte des Monatsdurchschnitts.
    @key p29g/abs5a/satz3 -/
def wochenGrenze (inDerWoche monatsdurchschnitt : Nat) : Bool := BDG.Mandat.wochenGrenzeEingehalten inDerWoche monatsdurchschnitt

/-- § 29g Abs 6 VBG: Ersatz an den Bund: Aktivitätsaufwand und ein Zuschlag von 50 % der Bezüge nach § 8a und der bei Beamten pensionsbeitragspflichtigen
    Bestandteile (Bruch mit Nenner 2).
    @key p29g/abs6/satz1 @key p29g/abs6/z1 @key p29g/abs6/z2/satz1 @key p29g/abs6/z2/lita @key p29g/abs6/z2/litb -/
def ersatzDoppelt (aktivitaetsaufwand zuschlagsBezuege : Nat) : Nat := BDG.Mandat.ersatzMandatDoppelt aktivitaetsaufwand zuschlagsBezuege

/-- § 29h Abs 1 VBG: Bürgermeister, Bezirksvorsteher und Mitglieder eines Stadtsenates oder Gemeindevorstandes sind auf Antrag unter Entfall der Bezüge außer
    Dienst zu stellen; § 29g gilt dann nicht.
    @key p29h/abs1/satz1 @key p29h/abs1/z1 @key p29h/abs1/z2 @key p29h/abs1/z3 @key p29h/abs1/s1 -/
def ausserDienststellung (antrag : Bool) (f : Gemeindefunktion) : Gewaehrung := BDG.Mandat.ausserDienststellung antrag f

/-- § 29h Abs 2 VBG mit § 29c Abs 1: Die Zeit zählt nicht für dienstzeitabhängige Rechte.
    @key p29h/abs2 -/
def ausserDienstZaehltFuerDienstzeit : Bool := VBG.Karenz.zaehltFuerDienstzeitRechte .karenzurlaub

example : mandatsfreistellung true true true false false .nein .nein = .anspruch ∧ mandatsfreistellung true false true false false .nein .nein = .ausgeschlossen ∧
    mandatsfreistellung true true false false false .nein .nein = .ausgeschlossen ∧ mandatsfreistellung true true true false true .nein .nein = .ausgeschlossen ∧
    mandatsfreistellung true true true false false .ja .nein = .ausgeschlossen ∧ freieZeitHoechstens .buergermeister = 180 ∧
    freieZeitHoechstens .bezirksvorsteher = 90 ∧ freistellungHoechstens 40 5 = 15 ∧ sollGrenzen .bezirksvorsteher 8 78 = true ∧ sollGrenzen .bezirksvorsteher 9 78 = false ∧
    wochenGrenze 20 40 = true ∧ wochenGrenze 21 40 = false ∧ ersatzDoppelt 1000 800 = 2800 ∧
    ausserDienststellung true .buergermeister = .anspruch ∧ ausserDienststellung true .gemeinderatOderBezirksvertretung = .ausgeschlossen ∧
    ausserDienstZaehltFuerDienstzeit = false := by decide

/-! ## Mandate im Nationalrat, Bundesrat, Landtag und weitere (§ 29i) -/

/-- § 29i Abs 1 VBG: Die §§ 17 bis 19 BDG gelten: Dienststellung nach dem Mandat oder Amt (Freistellung oder Außerdienststellung).
    @key p29i/abs1 -/
def mandatsStellung (f : BDG.Mandatsfreistellung.Funktion) (beantragtesProzent : Nat) (antragAusserDienst : Bool) : BDG.Mandatsfreistellung.Stellung :=
  BDG.Mandatsfreistellung.dienststellung f beantragtesProzent antragAusserDienst

/-- § 29i Abs 2 VBG: Abs 1 gilt abweichend von § 1 auch für die übrigen nicht beamteten Bundesbediensteten und die Landesvertragslehrpersonen.
    @key p29i/abs2 -/
def mandatsPersonenkreis (nichtBeamterBundesbediensteter landesvertragslehrperson : Bool) : Bool :=
  nichtBeamterBundesbediensteter || landesvertragslehrperson

example : mandatsStellung .nationalrat 25 false = BDG.Mandatsfreistellung.dienststellung .nationalrat 25 false ∧
    mandatsPersonenkreis true false = true ∧ mandatsPersonenkreis false true = true ∧ mandatsPersonenkreis false false = false := by decide

/-! ## Freistellung gegen Ersatz (§ 29j) -/

/-- § 29j Abs 1 VBG: volle Dienstfreistellung unter Fortzahlung („kann“) im öffentlichen Interesse, ohne wichtige dienstliche Gründe dagegen und gegen Ersatz;
    keine teilweise.
    @key p29j/abs1/satz1 @key p29j/abs1/z1 @key p29j/abs1/z2 @key p29j/abs1/s1 @key p29j/abs4 -/
def freistellungEinrichtung (antrag ersatz teilweise : Bool) (gruendeEntgegen oeffentlichesInteresse : Wertung) : Gewaehrung :=
  BDG.Mandat.volleFreistellungEinrichtung antrag ersatz teilweise gruendeEntgegen oeffentlichesInteresse

/-- § 29j Abs 1a VBG: öffentliches Interesse jedenfalls auch bei Wissenstransfer oder beruflicher Mobilität.
    @key p29j/abs1a -/
def oeffentlichesInteresse (wissenstransferOderMobilitaet : Bool) : Wertung :=
  BDG.Mandat.oeffentlichesInteresse78c wissenstransferOderMobilitaet

/-- § 29j Abs 2 und 3 VBG: Freistellung für eine Funktion in einer freiwilligen kollektivvertragsfähigen Berufsvereinigung: voll gegen Ersatz zu gewähren,
    teilweise gegen anteiligen Ersatz, wenn keine wichtigen dienstlichen Gründe entgegenstehen; nicht mit Sonderurlaub aus diesem Anlass verbinden.
    @key p29j/abs2 @key p29j/abs3/satz1 @key p29j/abs3/satz3 -/
def freistellungBerufsvereinigung (antrag ersatz teilweise sonderurlaubAusDiesemAnlass : Bool) (gruendeEntgegen : Wertung) : Gewaehrung :=
  BDG.Mandat.freistellungBerufsvereinigung antrag ersatz teilweise sonderurlaubAusDiesemAnlass gruendeEntgegen

example : freistellungEinrichtung true true false .nein .ja = .moeglich ∧ freistellungEinrichtung true true true .nein .ja = .ausgeschlossen ∧
    freistellungEinrichtung true false false .nein .ja = .ausgeschlossen ∧ oeffentlichesInteresse true = .ja ∧ oeffentlichesInteresse false = .offen ∧
    freistellungBerufsvereinigung true true false false .ja = .anspruch ∧ freistellungBerufsvereinigung true true true false .ja = .ausgeschlossen ∧
    freistellungBerufsvereinigung true true false true .nein = .ausgeschlossen := by decide

/-! ## Familienhospiz und schwerst erkrankte Kinder (§ 29k) -/

/-- § 29k Abs 1, 2 und 4 VBG: Für wen: nahe Angehörige (§ 29f Abs 2), Schwiegereltern, Schwiegerkinder, Wahl- und Pflegeeltern, Kinder des Lebensgefährten, oder
    ein im gemeinsamen Haushalt lebendes schwerst erkranktes Kind.
    @key p29k/abs1/s1/satz2 @key p29k/abs4/satz1 -/
def hospizPerson (p : Person) (schwiegerOderWahlElternOderKindLG schwersterkranktesKindImHaushalt : Bool) : Bool :=
  BDG.Freistellung.hospizPersonErfasst p schwiegerOderWahlElternOderKindLG schwersterkranktesKindImHaushalt

/-- § 29k Abs 1 und 2 VBG: Die verlangte Maßnahme (Dienstplanerleichterung, Herabsetzung gegen Kürzung oder Freistellung gegen Entfall) ist zu gewähren, wenn Grund
    und Verwandtschaft glaubhaft gemacht sind; Dienstplanerleichterungen nur ohne erhebliche Beeinträchtigung des Dienstbetriebs.
    @key p29k/abs1/satz1 @key p29k/abs1/z1 @key p29k/abs1/z2 @key p29k/abs1/z3 @key p29k/abs1/s1/satz1 @key p29k/abs1/s1/satz3 @key p29k/abs2/satz1 -/
def hospizGewaehrung (ansuchen personErfasst glaubhaft : Bool) (m : Massnahme) (beeintraechtigt : Wertung) : Gewaehrung :=
  BDG.Freistellung.massnahmeGewaehrung (ansuchen && glaubhaft) personErfasst m beeintraechtigt

/-- § 29k Abs 1 Schlussteil Satz 5 und Abs 4 Satz 2 VBG: Höchstdauer in Monaten (Sterbebegleitung 3, mit Verlängerung 6; schwerst erkranktes Kind 5, mit
    Verlängerung 9).
    @key p29k/abs1/s1/satz5 @key p29k/abs4/satz2 -/
def hoechstMonate (schwersterkranktesKind verlaengerung : Bool) : Nat := BDG.Freistellung.hospizHoechstdauer schwersterkranktesKind verlaengerung

/-- § 29k Abs 4 Satz 3 VBG: Nach Ausschöpfung höchstens zweimal erneut, je bis neun Monate, bei weiterer medizinisch notwendiger Therapie.
    @key p29k/abs4/satz3 -/
def weiteresVerlangen (ausgeschoepft weitereTherapie : Bool) (schonWeitere : Nat) : Bool :=
  BDG.Freistellung.weiteresVerlangen ausgeschoepft weitereTherapie schonWeitere

/-- § 29k Abs 3 VBG: Entscheidung der Personalstelle binnen fünf, über die Verlängerung binnen zehn Arbeitstagen.
    @key p29k/abs3 -/
def entscheidungsArbeitstage (verlaengerung : Bool) : Nat := BDG.Freistellung.entscheidungsArbeitstage verlaengerung

/-- § 29k Abs 7 Satz 1 VBG: Wegfall des Grundes binnen zwei Wochen melden; Ergebnis: rechtzeitig am `tag`?
    @key p29k/abs7/satz1 -/
def wegfallMeldungRechtzeitig (wegfall tag : Datum) : Wertung :=
  (Regel.zivilrecht.ende argKalender (toTag (plusTage wegfall 14))).rechtzeitig (toTag tag)

/-- § 29k Abs 7 Satz 2 VBG: Vorzeitige Beendigung auf Antrag („kann“) ohne entgegenstehende dienstliche Interessen; genannt sind Dienstplanerleichterung und
    gänzliche Freistellung, für die Herabsetzung keine Antwort.
    @key p29k/abs7/satz2 -/
def vorzeitigBeenden (m : Massnahme) (interessenEntgegen : Wertung) : Gewaehrung := BDG.Freistellung.hospizVorzeitigBeenden m interessenEntgegen

example : hospizPerson .sonstige true false = true ∧ hospizPerson .sonstige false false = false ∧
    hospizGewaehrung true true true .dienstfreistellung .nein = .anspruch ∧ hospizGewaehrung true true false .dienstfreistellung .nein = .ausgeschlossen ∧
    hospizGewaehrung false true true .herabsetzung .nein = .ausgeschlossen ∧ hospizGewaehrung true true true .dienstplanerleichterung .ja = .ausgeschlossen ∧
    hoechstMonate false true = 6 ∧ hoechstMonate true false = 5 ∧
    weiteresVerlangen true true 2 = false ∧ weiteresVerlangen true true 1 = true ∧ entscheidungsArbeitstage true = 10 ∧
    vorzeitigBeenden .herabsetzung .nein = .offen ∧ vorzeitigBeenden .dienstfreistellung .nein = .moeglich := by decide

example : wegfallMeldungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 15⟩ = .ja ∧ wegfallMeldungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 16⟩ = .nein ∧
    wegfallMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-! ## Gefahr, Sicherheitsfunktionen, sonstige Rechte und IKT (§§ 29l bis 29n) -/

/-- § 29l Abs 1 VBG: Kein Nachteil und keine Kündigung für das Verlassen des Gefahrenbereichs bei ernster und unmittelbarer Gefahr (ohne besondere Dienstpflichten
    zur Gefahrenabwehr) oder für eigene Abwehrmaßnahmen, wenn die Zuständigen nicht erreichbar sind und die Handlung nicht grob fahrlässig war.
    @key p29l/abs1/satz1 @key p29l/abs1/satz2 -/
def gefahrenschutz (besondereDienstpflichten verlaesstBeiErnsterGefahr eigeneMassnahmen zustaendigeNichtErreichbar : Bool)
    (grobFahrlaessig : Wertung) : Wertung :=
  if !eigeneMassnahmen && !verlaesstBeiErnsterGefahr then .offen
  else BDG.Freistellung.gefahrenschutz besondereDienstpflichten eigeneMassnahmen zustaendigeNichtErreichbar grobFahrlaessig

/-- § 29l Abs 2 VBG: Sicherheitsvertrauenspersonen, Sicherheitsfachkräfte, Arbeitsmediziner und deren Personal dürfen wegen dieser Tätigkeit nicht benachteiligt
    werden.
    @key p29l/abs2 -/
def sicherheitsfunktion (funktion wegenDerTaetigkeit : Bool) : Wertung :=
  BDG.Freistellung.sicherheitsfunktionGeschuetzt funktion wegenDerTaetigkeit

/-- § 29m VBG: Benachteiligung wegen Antrag oder Inanspruchnahme (Nebenbeschäftigung, Telearbeit, Kinderbetreuungsteilzeit, Pflegeteilzeit, Frühkarenz,
    Pflegefreistellung) oder wegen des Geltendmachens ist verboten, auch wegen des Informationsanspruchs (§ 4 Abs 2 und 8) und der Bezüge. `ja`: verboten.
    @key p29m/abs1 @key p29m/abs2/satz1 @key p29m/abs2/satz2 -/
def benachteiligungVerboten (r : Recht) (wegenDurchsetzung : Bool) : Wertung := BDG.Freistellung.benachteiligungVerboten r wegenDurchsetzung

/-- § 29n VBG: Die §§ 79c bis 79i BDG sind anzuwenden; die Zulässigkeit einer Kontrollmaßnahme richtet sich nach ihnen.
    @key p29n/t1 -/
def iktKontrolle (z : Zweck) (verdachtUndAuftrag erforderlich telefonie nachrichtenInhalte : Bool) (inhalteUnbedingtErforderlich : Wertung) : Wertung :=
  BDG.Mandat.kontrolleZulaessig z verdachtUndAuftrag erforderlich telefonie nachrichtenInhalte inhalteUnbedingtErforderlich

example : gefahrenschutz false true false false .nein = .ja ∧ gefahrenschutz false false false false .nein = .offen ∧
    gefahrenschutz true true false false .nein = .offen ∧ gefahrenschutz false false true true .nein = .ja ∧
    gefahrenschutz false false true true .ja = .nein ∧ sicherheitsfunktion true true = .ja ∧ sicherheitsfunktion true false = .offen ∧
    benachteiligungVerboten .telearbeit false = .ja ∧ benachteiligungVerboten .bezuege false = .offen ∧ benachteiligungVerboten .bezuege true = .ja ∧
    iktKontrolle .infrastruktur false true false false .nein = .ja ∧ iktKontrolle .klarstellen false true false false .nein = .nein := by decide

/-! ## Rehabilitationsbegleitung (§ 29p) -/

/-- § 29p Abs 1 VBG: Anspruch auf unbezahlte Dienstfreistellung zur notwendigen Begleitung: Kind (auch Wahl-, Pflege- oder Kind von Ehegatte, eingetragenem Partner
    oder Lebensgefährten) unter 14 mit bewilligtem stationärem Rehabilitationsaufenthalt, höchstens vier Wochen im Kalenderjahr.
    @key p29p/abs1 -/
def rehaBegleitung (erfasstesKind bewilligt : Bool) (alter bereitsWochen wochen : Nat) : Bool :=
  BDG.Freistellung.rehaBegleitung erfasstesKind bewilligt alter bereitsWochen wochen

/-- § 29p Abs 2 VBG: Aufteilung zwischen den Betreuungspersonen: jeder Teil mindestens eine Woche, gleichzeitig nur bei therapeutischer Notwendigkeit und dann
    zusammen höchstens vier Wochen, keine Pflegefreistellung im Anlassfall. Nacheinander mehr als vier Wochen zusammen, jede Person höchstens vier: offen.
    @key p29p/abs2/satz1 @key p29p/abs2/satz2 @key p29p/abs2/satz3 @key p29p/abs2/satz4 -/
def rehaAufteilung (gleichzeitig : Bool) (therapeutischNotwendig : Wertung) (wochenEins wochenZwei : Nat) (pflegefreistellungGenommen : Bool) : Wertung :=
  if !gleichzeitig && !pflegefreistellungGenommen && decide (4 < wochenEins + wochenZwei)
      && decide (wochenEins ≤ 4) && decide (wochenZwei ≤ 4) then .offen
  else BDG.Freistellung.rehaAufteilung gleichzeitig therapeutischNotwendig wochenEins wochenZwei pflegefreistellungGenommen

/-- § 29p Abs 3 VBG: Bewilligung spätestens eine Woche nach Zugang bei der Personalstelle vorlegen, mit Beginn und Dauer; Ergebnis: rechtzeitig am `tag`?
    @key p29p/abs3 -/
def bewilligungRechtzeitig (zugang tag : Datum) : Wertung :=
  (Regel.zivilrecht.ende argKalender (toTag (plusTage zugang 7))).rechtzeitig (toTag tag)

example : rehaBegleitung true true 13 0 4 = true ∧ rehaBegleitung true true 14 0 1 = false ∧ rehaBegleitung true true 5 3 2 = false ∧
    rehaBegleitung true false 5 0 1 = false ∧ rehaAufteilung false .nein 2 2 false = .ja ∧ rehaAufteilung false .nein 3 2 false = .offen ∧
    rehaAufteilung false .nein 5 2 false = .nein ∧ rehaAufteilung false .nein 2 5 false = .nein ∧ rehaAufteilung false .nein 0 5 false = .nein ∧
    rehaAufteilung false .nein 5 0 false = .nein ∧ rehaAufteilung true .ja 2 2 false = .ja ∧ rehaAufteilung true .ja 3 2 false = .nein ∧
    rehaAufteilung true .nein 1 1 false = .nein ∧ rehaAufteilung false .ja 3 2 true = .nein ∧
    rehaAufteilung false .nein 4 1 false = .offen ∧ rehaAufteilung false .nein 1 4 false = .offen ∧ rehaAufteilung false .nein 4 4 false = .offen := by decide

example : bewilligungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ bewilligungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    bewilligungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 15⟩ = .ja := by decide +kernel

/-! ## Nicht gerechnet

@nicht-modelliert p29f/abs4/satz1: Anmerkung des RIS (Abs 5 aufgehoben), kein Normsatz; die zweite Woche rechnet `reststunden`
@nicht-modelliert p29g/abs7: Verweis auf § 12e Abs 1, 3 und 4 GehG für die gekürzte Freistellung; Besoldungsfolgen, Gehaltsgesetz nicht formalisiert
@nicht-modelliert p29g/abs8: Personenkreis: alle vertraglich Bediensteten des Bundes; im Modulkopf genannt
@nicht-modelliert p29h/abs3: Personenkreis: alle vertraglich Bediensteten des Bundes; im Modulkopf genannt
@nicht-modelliert p29j/abs3/satz2: Verweis auf §§ 50c und 50d Abs 1 und 2 BDG für die teilweise Freistellung
@nicht-modelliert p29k/abs1/s1/satz4: Verweis auf §§ 50c und 50d Abs 1 und 2 BDG für die Herabsetzung
@nicht-modelliert p29k/abs2/satz2: schriftliche Bescheinigung über das Verwandtschaftsverhältnis nur auf Verlangen; eine Beweisfrage, die die Glaubhaftmachung nicht ändert
@nicht-modelliert p29k/abs5: Verweis auf §§ 12c und 12e GehG und § 29c Abs 2 für die Rechtsfolgen der Zeit; Gehaltsgesetz nicht formalisiert
@nicht-modelliert p29k/abs6: Personenkreis: alle vertraglich Bediensteten des Bundes; im Modulkopf genannt
-/

end AustrianLawLean.VBG.Freistellung
