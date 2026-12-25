import AustrianLawLean.TVG.Genehmigung

/-!
# Tierversuchsgesetz 2012: Geltungsbereich, Verbote, Tötung, Betäubung, Freilassung und besondere Tierarten (TVG 2012)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, geltende Fassung vom 25. Dezember 2026, Tierversuchsgesetz 2012, BGBl. I Nr. 114/2012 (Gesetzesnummer 20008142).
Dokumentnummern: § 1 `NOR40202160`; § 2 `NOR40224544`; § 4 `NOR40145541`; § 5 `NOR40145499`; § 6 `NOR40145500`; § 7 `NOR40145501`;
§ 8 `NOR40145502`; § 9 `NOR40145547`; § 10 `NOR40145504`; § 11 `NOR40145505`; § 12 `NOR40145506`; § 13 `NOR40145507`; § 14 `NOR40145508`;
§ 15 `NOR40145509`.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 44 Abs 1). Frühere Fassungen, am 25. Dezember 2026 nachgelesen: Die §§ 4 bis 15 stehen in den
Dokumenten von 2012 und 2013. § 2 wurde am 25. Juli 2020 ergänzt (Z 7a und Z 10, `NOR40145496` war die frühere Fassung); die hier
verwendete Z 1 ist gleich geblieben. § 4 Z 9a trat mit Ablauf des 10. Juli 2013 außer Kraft (§ 44 Abs 3); ihr Wortlaut ist im
Dokument nicht mehr abgedruckt, `verbotsgrundAm` sagt deshalb für Tage bis dahin nichts.

## Modellierte Bestimmungen

* **§ 1 Abs 1 und 2 (Geltungsbereich):** „lebende Wirbeltiere einschließlich a) selbständig Nahrung aufnehmender Larven und b) Föten von
  Säugetieren ab dem letzten Drittel ihrer normalen Entwicklung“, frühere Entwicklungsstadien unter den Voraussetzungen der Z 2 „sowie
  3. lebende Kopffüßer“. Abs 2: „Dieses Bundesgesetz ist nicht anzuwenden auf: 1. nichtexperimentelle landwirtschaftliche Praktiken, …
  sowie 6. Tiere gemäß Abs. 1, die nach den Bestimmungen des § 10 freigelassen oder privat untergebracht worden sind.“
* **§ 2 Z 1 (Tierversuch):** Verwendung zu Versuchs-, Ausbildungs- oder anderen wissenschaftlichen Zwecken ab der Schwelle des
  Kanüleneinstichs, „nicht jedoch das Töten von Tieren allein zum Zwecke der Verwendung ihrer Gewebe oder Organe“.
* **§ 4 (unzulässige Tierversuche):** alle geltenden Ziffern 1 bis 8, 9, 10 und 11. „Ein Tierversuch ist jedenfalls unzulässig, wenn …“
* **§ 5 (Zwecke):** „Tierversuche dürfen nur durchgeführt werden, soweit sie zu einem der folgenden Zwecke unerlässlich sind: …“
* **§ 6 Abs 1 Z 4 bis 6:** „Tierversuche dürfen nur im Rahmen von Projekten durchgeführt werden.“ / „Tierversuche dürfen nur in
  Einrichtungen von Verwendern durchgeführt werden, es sei denn, dies ist wissenschaftlich begründet und von der zuständigen Behörde
  genehmigt.“
* **§ 7 (Tötung):** Abs 5: „Die Abs. 2 und 3 gelten nicht, wenn ein Tier in einer Notsituation aus Gründen des Tierschutzes, der
  öffentlichen Gesundheit, der öffentlichen Sicherheit, der Tiergesundheit oder des Umweltschutzes getötet werden muss.“
* **§ 8 (Betäubung):** „Tierversuche sind grundsätzlich unter Vollnarkose oder örtlicher Betäubung der Tiere durchzuführen, es sei denn,
  die Betäubung 1. wird für das Tier für traumatischer gehalten als der Tierversuch selbst oder 2. ist mit dem Zweck des Tierversuchs
  unvereinbar.“
* **§ 9 Abs 2:** „In Ausnahmefällen darf die zuständige Behörde abweichend von Abs. 1 Z 1 und nach einer tierärztlichen Untersuchung des
  Tieres die erneute Verwendung eines Tieres genehmigen, wenn das Tier nicht mehr als einmal in einem Tierversuch verwendet worden ist,
  der starke Schmerzen, schwere Ängste oder vergleichbare Leiden verursacht hat.“
* **§§ 10 und 11 (Freilassung, Abschluss, Töten am Ende):** „Ein Tier ist zu töten, wenn davon auszugehen ist, dass es 1. weiterhin a)
  mittelstarke oder starke Schmerzen oder b) mittelschwere oder schwere Leiden oder Ängste empfinden wird oder 2. mittelschwere oder
  schwere dauerhafte Schäden erleiden wird.“
* **§§ 12 bis 15 (gefährdete Arten, Primaten, Wildtiere, eigens gezüchtete Tiere).**

## Lesarten

* **§ 4 „jedenfalls“:** Die Liste ist nicht abschließend für die Zulässigkeit; `.nein` in `verbotsgrundNach4` heißt nur, dass keine Ziffer
  des § 4 greift, nicht, dass der Versuch zulässig ist.
* **§ 4 Z 11:** Die Ausnahmen lit a bis c gelten je für sich. Lit c wird samt ihrem Schlussteil („und nach dem anerkannten Stand der
  Wissenschaften stehen keine gleichwertigen Ersatzmethoden zur Verfügung“) als eine Voraussetzung eingegeben.
* **§ 8 Abs 1:** Ob die Betäubung traumatischer oder mit dem Zweck unvereinbar ist, ist eine Wertung.
* **§ 12 bei gefährdeten Primaten:** § 12 Abs 2 sagt, Primaten dürften „nur unter den Voraussetzungen des § 13“ verwendet werden. Ob für
  Primaten einer gefährdeten Art daneben auch § 12 Abs 1 (Arterhaltung oder wesentlicher biomedizinischer Zweck, Begründung) verlangt ist,
  lässt das Modell offen (`primatenVersuch`).
* **§ 39 und § 4:** Die Strafbarkeit steht in `TVG/Uebergang.lean`.

## Rechtsprechung

Abfrage `ris.py judikatur "TierversuchsG 2012" --gericht Vwgh` am 25. Dezember 2026: fünf Rechtssätze; keiner davon legt die §§ 4 bis 15
aus. Ro 2019/10/0019 nennt die §§ 1 und 2 zur Behördenzuständigkeit (§ 2 Z 8). OGH und VfGH: siehe
`TVG/Genehmigung.lean`.

## Befunde

* **Eine Notsituation hebt die Voraussetzungen des § 7 Abs 2 und 3 auf, nicht den Abs 1 (`notsituation_nur_abs2_3`):** Auch dann darf nur
  unter geringstmöglichen Schmerzen, Leiden und Ängsten getötet werden.
* **Große Menschenaffen sind ohne Ausnahme ausgeschlossen (`menschenaffen_nie`):** Weder § 12 noch § 13 helfen.
* **Die Ausnahme des § 9 Abs 2 setzt Z 2 bis 4 voraus (`erneuteVerwendungAbs2_ohne_z2_bis_z4`):** Sie weicht nur von Z 1 ab.

## Nicht modelliert

* § 2 Z 2 bis 10 (Begriffe, als Eingaben verwendet), § 3 Abs 2 und 3 (Zuordnung der Schweregrade), § 6 Abs 1 Z 1 bis 3 und 7 bis 10 sowie
  Abs 2 und 3 (Gestaltungsgrundsätze ohne eigene Rechtsfolge in Zahlen).
* § 11 Abs 2 Satz 1 und 2 (Entscheidung am Versuchsende, Behandlung) und Abs 3 (Pflege), § 13 Abs 3, § 14 Abs 2 und 3.
* § 10 Abs 2 Satz 2 (Auswilderungsprogramm für wildlebende Tiere, „gegebenenfalls“).
* Die Verordnungen nach § 43 (zulässige Tötungsmethoden, Liste der eigens zu züchtenden Arten, als überholt erklärte Methoden).
-/

-- Modultabelle: §§ 1, 2, 4 bis 15 TVG 2012 | `menschenaffen_nie`, `notsituation_nur_abs2_3`, `erneuteVerwendungAbs2_ohne_z2_bis_z4`

namespace AustrianLawLean.TVG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Geltungsbereich und Begriff (§§ 1 und 2) -/

/-- Das Tier nach § 1 Abs 1: Art und Entwicklungsstadium. `frueheresStadium` ist ein Stadium vor dem der Z 1; dann zählt, ob es über
    dieses hinaus weiterleben soll und danach voraussichtlich Schmerzen, Leiden, Ängste oder dauerhafte Schäden erleidet (Z 2). -/
inductive Tier where
  | wirbeltier
  | larveFrisstSelbstaendig
  | saeugetierFoetusLetztesDrittel
  | frueheresStadium (weiterlebenUndLeiden : Bool)
  | kopffuesser
  | sonstiges
  deriving DecidableEq, Repr

/-- § 1 Abs 1: geschützt, wenn zu wissenschaftlichen oder Bildungszwecken verwendet oder zu verwenden. -/
def geschuetzt (t : Tier) (wissenschaftOderBildung : Bool) : Bool :=
  wissenschaftOderBildung && (match t with
    | .wirbeltier | .larveFrisstSelbstaendig | .saeugetierFoetusLetztesDrittel | .kopffuesser => true
    | .frueheresStadium w => w
    | .sonstiges => false)

/-- § 1 Abs 2: die sechs Ausnahmen. -/
inductive Ausnahme12 where
  | landwirtschaftlich
  | veterinaerklinisch
  | anerkannteTierhaltung
  | identifizierung
  | unterDerSchwelle
  | freigelassenOderPrivat
  deriving DecidableEq, Repr

/-- § 1: ist das Gesetz anzuwenden? -/
def anwendbar (t : Tier) (wissenschaftOderBildung : Bool) (ausnahmen : List Ausnahme12) : Bool :=
  geschuetzt t wissenschaftOderBildung && ausnahmen.isEmpty

/-- § 2 Z 1: ist die Verwendung ein Tierversuch? `zweck` ist die Wertung, ob sie „zu Versuchs-, Ausbildungs- oder anderen
    wissenschaftlichen Zwecken“ geschieht, `schwelle`, ob lit a, b oder c erfüllt ist (Belastung mindestens wie bei einem
    Kanüleneinstich); das Töten allein zur Verwendung der Gewebe oder Organe zählt nie. -/
def istTierversuch (zweck : Wertung) (nurToetenFuerGewebe : Bool) (schwelle : Wertung) : Wertung :=
  if nurToetenFuerGewebe then .nein else und zweck schwelle

/-! ## Verbotsgründe (§ 4) -/

/-- Die Tatsachen und Wertungen, an denen § 4 hängt. Tierarten sind Tatsachen, alles Bewertende ist eine `Wertung`. -/
structure Verbotsfall where
  /-- Z 1: zufriedenstellende und zulässige Methode ohne lebende Tiere. -/
  ersatzOhneTiere : Wertung
  /-- Z 2: Ergebnisse eines gleichen Versuchs zugänglich, ohne berechtigte Zweifel. -/
  ergebnisseZugaenglich : Wertung
  /-- Z 3 lit a: weder zusätzliche noch neue Erkenntnisse zu erwarten. -/
  keineErkenntnisse : Wertung
  /-- Z 3 lit b: auch zu Kontrollzwecken nicht erforderlich. -/
  nichtAlsKontrolle : Wertung
  /-- Z 4: Methode, die die Verordnung nach § 43 Abs 2 Z 1 für unzulässig erklärt hat. -/
  methodeVerordnetUnzulaessig : Bool
  /-- Z 5 lit a: Schimpansen, Bonobos, Gorillas, Orang-Utans oder Gibbons. -/
  menschenaffe : Bool
  /-- Z 5 lit b: streunende oder verwilderte Tiere. -/
  streunend : Bool
  /-- Z 6: Weißohrseidenäffchen. -/
  weissohrseidenaffe : Bool
  /-- Z 7 lit a: anderer nichtmenschlicher Primat (§ 13 Abs 1). -/
  andererPrimat : Bool
  /-- Z 6 und 7: Nachkomme von in Gefangenschaft gezüchteten Tieren. -/
  nachkommeGefangenschaft : Bool
  /-- Z 6 und 7: aus einer sich selbst erhaltenden Kolonie bezogen. -/
  ausSelbsterhaltenderKolonie : Bool
  /-- Z 7 lit b: die Frist ist abgelaufen: fünf Jahre nach Veröffentlichung der Durchführbarkeitsstudie, oder die dort empfohlene längere. -/
  primatenFristAbgelaufen : Wertung
  /-- Z 8: starke, voraussichtlich lang anhaltende, nicht linderbare Schmerzen, Leiden oder Ängste. -/
  schwerNichtLinderbar : Wertung
  /-- Z 8 lit a: aus wissenschaftlich berechtigten Gründen erforderlich. -/
  wissenschaftlichErforderlich : Wertung
  /-- Z 8 lit b: es werden nichtmenschliche Primaten nach § 13 verwendet. -/
  mitPrimaten : Bool
  /-- Z 9: ohne Betäubung. -/
  ohneBetaeubung : Bool
  /-- Z 9 lit a: führt zu schweren Verletzungen, die starke Schmerzen hervorrufen können. -/
  schwereVerletzungen : Wertung
  /-- Z 9 lit b: es werden Substanzen verabreicht, die das Äußern von Schmerzen verhindern oder beschränken. -/
  substanzenGegenAeusserung : Bool
  /-- Z 10: nach Art 18 der Kosmetikverordnung unzulässig. -/
  kosmetikUnzulaessig : Bool
  /-- Z 11: einziges Ziel ist die LD-50, Beobachtung nur der Mortalität. -/
  nurLd50 : Bool
  /-- Z 11 lit b: aufgrund geltender Gesetze erforderlich. -/
  gesetzlichErforderlich : Bool
  /-- Z 11 lit c: biologische Standardisierung oder Arzneimittelprüfung ohne gleichwertige Ersatzmethode. -/
  arzneimittelOhneErsatz : Wertung

/-- Z 6: Weißohrseidenäffchen, die weder Nachkommen aus Gefangenschaft noch aus einer Kolonie sind. -/
def z6 (f : Verbotsfall) : Bool :=
  f.weissohrseidenaffe && !f.nachkommeGefangenschaft && !f.ausSelbsterhaltenderKolonie

/-- Z 7: andere Primaten ohne Gefangenschaftszucht oder Kolonie, sobald die Frist abgelaufen ist. -/
def z7 (f : Verbotsfall) : Wertung :=
  und (ofBool (f.andererPrimat && !f.nachkommeGefangenschaft && !f.ausSelbsterhaltenderKolonie)) f.primatenFristAbgelaufen

/-- Z 8: schwer und nicht linderbar, außer (erforderlich und keine Primaten). Weißohrseidenäffchen und andere Primaten zählen immer als
    Primaten, auch wenn `mitPrimaten` nicht gesetzt ist. -/
def z8 (f : Verbotsfall) : Wertung :=
  und f.schwerNichtLinderbar (nicht (und f.wissenschaftlichErforderlich
    (ofBool (!(f.mitPrimaten || f.weissohrseidenaffe || f.andererPrimat)))))

/-- Z 9: ohne Betäubung und entweder schwere Verletzungen oder Substanzen gegen die Schmerzäußerung. -/
def z9 (f : Verbotsfall) : Wertung :=
  und (ofBool f.ohneBetaeubung) (oder f.schwereVerletzungen (ofBool f.substanzenGegenAeusserung))

/-- Z 11: nur LD-50, außer lit b oder c. Weitere Beobachtungen (lit a) sind schon in `nurLd50 = false` enthalten. -/
def z11 (f : Verbotsfall) : Wertung :=
  und (ofBool (f.nurLd50 && !f.gesetzlichErforderlich)) (nicht f.arzneimittelOhneErsatz)

/-- § 4 Z 1 bis 8, 9, 10, 11: greift ein Verbotsgrund? `.nein` heißt: keine Ziffer greift, nicht „zulässig“ (§ 4 sagt „jedenfalls“). -/
def verbotsgrundNach4 (f : Verbotsfall) : Wertung :=
  oder f.ersatzOhneTiere
  (oder f.ergebnisseZugaenglich
  (oder (und f.keineErkenntnisse f.nichtAlsKontrolle)
  (oder (ofBool (f.methodeVerordnetUnzulaessig || f.menschenaffe || f.streunend || z6 f || f.kosmetikUnzulaessig))
  (oder (z7 f) (oder (z8 f) (oder (z9 f) (z11 f)))))))

/-- § 4 am Tag des Tierversuchs. Vor dem 1. Jänner 2013 galt das Tierversuchsgesetz 1989 (`offen`). Bis zum 10. Juli 2013 ist Z 10 nicht
    anzuwenden (§ 42 Abs 10) und gilt Z 9a, deren Wortlaut nicht mehr vorliegt: Ohne anderen Grund bleibt das Ergebnis dann `offen`. -/
def verbotsgrundAm (stichtag : Datum) (f : Verbotsfall) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then .offen
  else if Datum.le stichtag ⟨2013, 7, 10⟩ then
    (if verbotsgrundNach4 { f with kosmetikUnzulaessig := false } == .ja then .ja else .offen)
  else verbotsgrundNach4 f

/-! ## Zweck, Grundsätze, Tötung, Betäubung (§§ 5 bis 8) -/

/-- Die Zwecke des § 5 Z 1 bis 7. -/
inductive Zweck where
  | grundlagenforschung
  | angewandteForschungKrankheit
  | angewandteForschungPhysiologie
  | tierwohlLandwirtschaft
  | arzneimittelPruefung
  | umweltschutz
  | arterhaltung
  | ausbildung
  | forensik
  deriving DecidableEq, Repr

/-- § 5: der Versuch muss zu einem der Zwecke unerlässlich sein; Z 3 (Arzneimittel und andere Produkte) nur, wenn es zur Erreichung der
    Ziele der Z 2 erforderlich ist. Ohne Zweck (`none`) ist es `nein`. -/
def zweckZulaessig (z : Option Zweck) (unerlaesslich erforderlichFuerZ2 : Wertung) : Wertung :=
  match z with
  | none => .nein
  | some .arzneimittelPruefung => und unerlaesslich erforderlichFuerZ2
  | some _ => unerlaesslich

/-- § 6 Abs 1 Z 4 bis 6: nur im Rahmen eines Projekts, in Einrichtungen eines Verwenders (außer wissenschaftlich begründet und genehmigt)
    und an Tieren, deren Eignung die Projektleitung festgestellt hat. `.ja` heißt: diese drei Grundsätze stehen nicht entgegen. -/
def grundsaetzeEingehalten (imProjekt inVerwenderEinrichtung ausserhalbBegruendet ausserhalbGenehmigt eignungFestgestellt : Bool) : Bool :=
  imProjekt && (inVerwenderEinrichtung || (ausserhalbBegruendet && ausserhalbGenehmigt)) && eignungFestgestellt

/-- Die Umstände einer Tötung (§ 7). -/
structure Toetung where
  /-- Abs 1: unter geringstmöglichen Schmerzen, Leiden und Ängsten. -/
  geringstmoeglich : Wertung
  /-- Abs 2 Z 1: in einer Einrichtung eines Züchters, Lieferanten oder Verwenders oder im Rahmen einer Feldstudie. -/
  zulaessigerOrt : Bool
  /-- Abs 2 Z 2: von sachkundigem Personal. -/
  sachkundig : Bool
  /-- Abs 3: Methode nach der Verordnung oder Tierart, für die die Verordnung keine nennt. -/
  methodeVerordnet : Bool
  /-- Abs 4: von der Behörde gewährte Ausnahme von der Methode. -/
  ausnahmeGenehmigt : Bool
  /-- Abs 5: Notsituation aus den genannten Gründen. -/
  notsituation : Bool

/-- § 7 Abs 1 bis 5: ist die Tötung zulässig? Abs 1 gilt immer, Abs 2 und 3 nicht in der Notsituation. -/
def toetungZulaessig (t : Toetung) : Wertung :=
  und t.geringstmoeglich
    (ofBool (t.notsituation || (t.zulaessigerOrt && t.sachkundig && (t.methodeVerordnet || t.ausnahmeGenehmigt))))

/-- § 8 Abs 1: darf ohne Betäubung durchgeführt werden? Nur, wenn die Betäubung traumatischer gehalten wird als der Versuch oder mit dem
    Zweck unvereinbar ist. -/
def ohneBetaeubungZulaessig (traumatischer unvereinbar : Wertung) : Wertung := oder traumatischer unvereinbar

/-! ## Erneute Verwendung (§ 9 Abs 2) -/

/-- § 9 Abs 2: darf die Behörde abweichend von Abs 1 Z 1 genehmigen? Vorausgesetzt ist, dass Abs 1 greift (auch andere Tiere kommen in
    Betracht, `erneuteVerwendung`). `anzahlSchwer` ist die Zahl der früheren Versuche mit starken
    Schmerzen, schweren Ängsten oder vergleichbaren Leiden. `ausnahmefall` ist die Wertung zu „In Ausnahmefällen“. Die übrigen
    Voraussetzungen des Abs 1 (Z 2 bis 4) bleiben. -/
def erneuteVerwendungAbs2 (anzahlSchwer : Nat) (tieraerztlichUntersucht : Bool) (ausnahmefall : Wertung)
    (neu : Schwere) (wiederhergestellt empfehlung : Bool) : Wertung :=
  if neu == .schwer || !wiederhergestellt || !empfehlung then .nein
  else und (ofBool (decide (anzahlSchwer ≤ 1) && tieraerztlichUntersucht)) ausnahmefall

/-! ## Freilassung und Abschluss (§§ 10 und 11) -/

/-- § 10 Abs 1: darf das Tier privat untergebracht oder zurückgebracht werden? -/
def freilassungZulaessig (gesundheitErlaubt keineGefahr massnahmenFuerWohlergehen : Wertung) : Wertung :=
  und gesundheitErlaubt (und keineGefahr massnahmenFuerWohlergehen)

/-- § 10 Abs 2: die private Unterbringung durch Züchter, Lieferanten oder Verwender setzt ein Programm mit Sozialisierung voraus.
    Für andere Halter sagt Abs 2 nichts (`none`). -/
def privatprogrammErfuellt (zuechterLieferantVerwender privat hatProgramm : Bool) : Option Bool :=
  if !privat then none
  else if !zuechterLieferantVerwender then none
  else some hatProgramm

/-- § 11 Abs 1: ist der Tierversuch beendet? Entweder sind keine weiteren Beobachtungen anzustellen (Z 1) oder, nur bei neuen genetisch
    veränderten Tierlinien (Z 2 verweist auf Z 1 lit b), von der Nachkommenschaft ist keine Belastung mehr zu erwarten. -/
def versuchBeendet (keineBeobachtungenMehr neueGvLinie keineBelastungNachkommen : Bool) : Bool :=
  keineBeobachtungenMehr || (neueGvLinie && keineBelastungNachkommen)

/-- Stärke der zu erwartenden Schmerzen, Leiden oder Schäden. -/
inductive Grad where
  | keine
  | gering
  | mittel
  | stark
  deriving DecidableEq, Repr

/-- Mindestens mittlere Stärke. -/
def Grad.mindestensMittel : Grad → Bool
  | .keine | .gering => false
  | .mittel | .stark => true

/-- § 11 Abs 2 letzter Satz: ist das Tier zu töten? Grundlage ist die Prognose, dass es weiterhin mindestens mittlere Schmerzen oder
    Leiden oder Ängste empfinden oder mindestens mittlere dauerhafte Schäden erleiden wird. -/
def zuToeten (schmerzen leidenAengste dauerschaden : Grad) : Bool :=
  schmerzen.mindestensMittel || leidenAengste.mindestensMittel || dauerschaden.mindestensMittel

/-! ## Besondere Tierarten (§§ 12 bis 15) -/

/-- § 12 Abs 1: gefährdete Arten nur zur Arterhaltung oder zu wesentlichen biomedizinischen Zwecken und mit Begründung, dass andere
    Arten nicht genügen. -/
def gefaehrdeteArtZulaessig (arterhaltungOderBiomedizin begruendung : Wertung) : Wertung :=
  und arterhaltungOderBiomedizin begruendung

/-- § 13 Abs 1 und 2: Zweck eines Primatenversuchs. Z 1 lit a: § 5 Z 2 lit a oder Z 3, für zur Entkräftung führende oder potentiell
    lebensbedrohliche Zustände beim Menschen; lit b: § 5 Z 1 oder Z 5. Bei gefährdeten Primaten (Abs 2) scheidet die
    Grundlagenforschung aus. -/
def primatenZweck (z : Zweck) (schwererZustandMensch gefaehrdet : Bool) : Bool :=
  match z with
  | .grundlagenforschung => !gefaehrdet
  | .arterhaltung => true
  | .angewandteForschungKrankheit | .arzneimittelPruefung => schwererZustandMensch
  | _ => false

/-- §§ 4 Z 5 lit a, 12, 13: darf ein Versuch an einem nichtmenschlichen Primaten durchgeführt werden? `.ja` betrifft nur diese drei
    Bestimmungen. `begruendung` meint § 13 Abs 1 Z 2
    („andere Tierarten“), `begruendungGefaehrdet` § 12 Abs 1 Z 2. Bei gefährdeten Primaten ist offen, ob § 12 Abs 1 daneben gilt (Lesarten
    im Kopf). -/
def primatenVersuch (menschenaffe gefaehrdet : Bool) (z : Zweck) (schwererZustandMensch : Bool)
    (begruendung begruendungGefaehrdet arterhaltungOderBiomedizin : Wertung) : Wertung :=
  if menschenaffe || !primatenZweck z schwererZustandMensch gefaehrdet then .nein
  else if gefaehrdet then
    (match begruendung, begruendungGefaehrdet, arterhaltungOderBiomedizin with
      | .nein, _, _ => .nein
      | .ja, .ja, .ja => .ja
      | _, _, _ => .offen)
  else begruendung

/-- § 14 Abs 1: wildlebende Tiere nur, wenn ein eigens gezüchtetes Tier nicht genügt, dies wissenschaftlich begründet und genehmigt ist. -/
def wildtierZulaessig (zuchttierGenuegt wissenschaftlichBegruendet : Wertung) (genehmigt : Bool) : Wertung :=
  und (nicht zuchttierGenuegt) (und wissenschaftlichBegruendet (ofBool genehmigt))

/-- § 15: Tiere der in der Verordnung genannten Arten nur, wenn eigens gezüchtet, außer die Behörde genehmigt eine begründete Ausnahme. -/
def zuchttierErfordernisErfuellt (artInVerordnung eigensGezuechtet ausnahmeGenehmigt : Bool) : Bool :=
  !artInVerordnung || eigensGezuechtet || ausnahmeGenehmigt

/-! ## Sätze -/

/-- Ein großer Menschenaffe ist in keinem Fall zulässig: weder § 12 noch § 13 helfen. -/
theorem menschenaffen_nie (g : Bool) (z : Zweck) (s : Bool) (b c a : Wertung) :
    primatenVersuch true g z s b c a = .nein := by
  simp [primatenVersuch]

/-- Ein Menschenaffe erfüllt stets den Verbotsgrund des § 4 Z 5 lit a, wie immer die übrigen Umstände sind. -/
theorem menschenaffe_verbotsgrund (f : Verbotsfall) (h : f.menschenaffe = true) : verbotsgrundNach4 f = .ja := by
  unfold verbotsgrundNach4
  rw [h]
  have oder_ja_rechts : ∀ x y : Wertung, y = .ja → oder x y = .ja := by
    intro x y hy; subst hy; cases x <;> rfl
  refine oder_ja_rechts _ _ (oder_ja_rechts _ _ (oder_ja_rechts _ _ ?_))
  generalize oder (z7 f) (oder (z8 f) (oder (z9 f) (z11 f))) = r
  cases r <;> simp [ofBool, oder]

/-- In der Notsituation entfallen Ort, Sachkunde und Methode, Abs 1 bleibt. -/
theorem notsituation_nur_abs2_3 (w : Wertung) (o s m a : Bool) :
    toetungZulaessig ⟨w, o, s, m, a, true⟩ = w := by
  cases w <;> rfl

/-- § 9 Abs 2 hilft nicht über fehlende Erholung (Z 2), einen schweren neuen Versuch (Z 3) oder eine fehlende Empfehlung (Z 4) hinweg. -/
theorem erneuteVerwendungAbs2_ohne_z2_bis_z4 (n : Nat) (u w e : Bool) (a : Wertung) (s : Schwere)
    (h : s = .schwer ∨ w = false ∨ e = false) : erneuteVerwendungAbs2 n u a s w e = .nein := by
  rcases h with h | h | h <;> subst h <;> simp [erneuteVerwendungAbs2]

/-- Grundlagenforschung rechtfertigt bei gefährdeten Primaten keinen Versuch (§ 13 Abs 2), bei anderen Primaten kann sie es. -/
theorem grundlagenforschung_gefaehrdete_primaten (s : Bool) (b c a : Wertung) :
    primatenVersuch false true .grundlagenforschung s b c a = .nein ∧ primatenVersuch false false .grundlagenforschung s b c a = b := by
  simp [primatenVersuch, primatenZweck]

/-! ## Beispiele -/

/-- Ein Fall ohne jeden Verbotsgrund. -/
def musterUnbedenklich : Verbotsfall :=
  ⟨.nein, .nein, .nein, .nein, false, false, false, false, false, false, false, .nein, .nein, .nein, false, false, .nein, false, false,
    false, false, .nein⟩

example : anwendbar .wirbeltier true [] = true := by decide
example : anwendbar .wirbeltier false [] = false := by decide
example : anwendbar .wirbeltier true [.landwirtschaftlich] = false := by decide
example : anwendbar (.frueheresStadium false) true [] = false := by decide
example : anwendbar (.frueheresStadium true) true [] = true := by decide
example : anwendbar .sonstiges true [] = false := by decide
example : istTierversuch .ja true .ja = .nein := by decide
example : istTierversuch .ja false .ja = .ja := by decide
example : istTierversuch .nein false .ja = .nein := by decide
example : istTierversuch .offen false .ja = .offen := by decide
example : istTierversuch .offen false .nein = .nein := by decide
example : verbotsgrundNach4 musterUnbedenklich = .nein := by decide
example : verbotsgrundNach4 { musterUnbedenklich with ersatzOhneTiere := .offen } = .offen := by decide
example : verbotsgrundNach4 { musterUnbedenklich with keineErkenntnisse := .ja } = .nein := by decide
example : verbotsgrundNach4 { musterUnbedenklich with keineErkenntnisse := .ja, nichtAlsKontrolle := .ja } = .ja := by decide
example : verbotsgrundNach4 { musterUnbedenklich with weissohrseidenaffe := true } = .ja := by decide
example : verbotsgrundNach4 { musterUnbedenklich with weissohrseidenaffe := true, ausSelbsterhaltenderKolonie := true } = .nein := by decide
example :
    verbotsgrundNach4 { musterUnbedenklich with andererPrimat := true, primatenFristAbgelaufen := .offen } = .offen := by decide
example :
    verbotsgrundNach4 { musterUnbedenklich with andererPrimat := true, nachkommeGefangenschaft := true, primatenFristAbgelaufen := .ja } = .nein := by decide
-- Z 8: erforderlich ohne Primaten ist erlaubt, mit Primaten nicht
example : verbotsgrundNach4 { musterUnbedenklich with schwerNichtLinderbar := .ja, wissenschaftlichErforderlich := .ja } = .nein := by decide
example :
    verbotsgrundNach4 { musterUnbedenklich with schwerNichtLinderbar := .ja, wissenschaftlichErforderlich := .ja, mitPrimaten := true } = .ja := by decide
-- Z 9: ohne Betäubung allein reicht nicht
example : verbotsgrundNach4 { musterUnbedenklich with ohneBetaeubung := true } = .nein := by decide
example : verbotsgrundNach4 { musterUnbedenklich with ohneBetaeubung := true, substanzenGegenAeusserung := true } = .ja := by decide
example : verbotsgrundNach4 { musterUnbedenklich with nurLd50 := true } = .ja := by decide
example : verbotsgrundNach4 { musterUnbedenklich with nurLd50 := true, gesetzlichErforderlich := true } = .nein := by decide
example : verbotsgrundNach4 { musterUnbedenklich with nurLd50 := true, arzneimittelOhneErsatz := .ja } = .nein := by decide
-- Stichtage: 10. und 11. Juli 2013 (§ 42 Abs 10), 31. Dezember 2012
example : verbotsgrundAm ⟨2012, 12, 31⟩ { musterUnbedenklich with menschenaffe := true } = .offen := by decide
example : verbotsgrundAm ⟨2013, 7, 10⟩ { musterUnbedenklich with kosmetikUnzulaessig := true } = .offen := by decide
example : verbotsgrundAm ⟨2013, 7, 11⟩ { musterUnbedenklich with kosmetikUnzulaessig := true } = .ja := by decide
example : verbotsgrundAm ⟨2013, 7, 10⟩ { musterUnbedenklich with menschenaffe := true } = .ja := by decide
example : verbotsgrundAm ⟨2013, 7, 10⟩ musterUnbedenklich = .offen := by decide
example : verbotsgrundAm ⟨2026, 1, 1⟩ musterUnbedenklich = .nein := by decide
example : zweckZulaessig (some .ausbildung) .ja .nein = .ja := by decide
example : zweckZulaessig (some .arzneimittelPruefung) .ja .nein = .nein := by decide
example : zweckZulaessig none .ja .ja = .nein := by decide
example : grundsaetzeEingehalten true true false false true = true := by decide
example : grundsaetzeEingehalten true false true false true = false := by decide
example : grundsaetzeEingehalten true false true true true = true := by decide
example : toetungZulaessig ⟨.ja, true, true, true, false, false⟩ = .ja := by decide
example : toetungZulaessig ⟨.ja, true, false, true, false, false⟩ = .nein := by decide
example : toetungZulaessig ⟨.ja, true, true, false, true, false⟩ = .ja := by decide
example : toetungZulaessig ⟨.nein, false, false, false, false, true⟩ = .nein := by decide
example : ohneBetaeubungZulaessig .nein .nein = .nein := by decide
example : ohneBetaeubungZulaessig .nein .ja = .ja := by decide
example : erneuteVerwendungAbs2 1 true .ja .gering true true = .ja := by decide
example : erneuteVerwendungAbs2 2 true .ja .gering true true = .nein := by decide
example : erneuteVerwendungAbs2 1 true .offen .gering true true = .offen := by decide
example : erneuteVerwendungAbs2 1 true .nein .gering true true = .nein := by decide
example : erneuteVerwendungAbs2 2 true .offen .gering true true = .nein := by decide
example : erneuteVerwendungAbs2 1 false .ja .gering true true = .nein := by decide
example : freilassungZulaessig .ja .ja .nein = .nein := by decide
example : privatprogrammErfuellt true true false = some false := by decide
example : privatprogrammErfuellt false true false = none := by decide
example : versuchBeendet false true true = true ∧ versuchBeendet false false true = false ∧ versuchBeendet false true false = false := by decide
example : zuToeten .gering .gering .gering = false := by decide
example : zuToeten .mittel .keine .keine = true := by decide
example : zuToeten .keine .keine .mittel = true := by decide
example : gefaehrdeteArtZulaessig .ja .offen = .offen := by decide
example : primatenVersuch false false .angewandteForschungKrankheit true .ja .offen .nein = .ja := by decide
example : primatenVersuch false false .angewandteForschungKrankheit false .ja .ja .ja = .nein := by decide
example : primatenVersuch false false .ausbildung true .ja .ja .ja = .nein := by decide
example : primatenVersuch false true .arterhaltung false .ja .ja .nein = .offen := by decide
example : primatenVersuch false true .arterhaltung false .ja .ja .ja = .ja := by decide
example : primatenVersuch false true .arterhaltung false .ja .nein .ja = .offen := by decide
example : wildtierZulaessig .nein .ja true = .ja := by decide
example : wildtierZulaessig .ja .ja true = .nein := by decide
example : zuchttierErfordernisErfuellt true false false = false := by decide
example : zuchttierErfordernisErfuellt false false false = true := by decide

end AustrianLawLean.TVG
