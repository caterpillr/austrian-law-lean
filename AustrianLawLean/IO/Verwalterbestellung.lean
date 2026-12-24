import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Bestellung, Unabhängigkeit und Enthebung des Insolvenzverwalters (§§ 80 bis 80b, 85 bis 87 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 80 (`NOR40237144`), § 80a (`NOR40118461`), § 80b (`NOR40236935`), § 85 (`NOR40236938`), § 86 (`NOR40236939`), § 87 (`NOR40118472`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 90 (`NOR40236941`, gerechnet in `IO.Glaeubigerausschuss`), § 91 (`NOR40236942`), § 190 (`NOR40236980`), § 283 (`NOR40237003`).

* **§ 80 Abs 1:** Das Gericht hat „von Amts wegen einen Insolvenzverwalter zu bestellen“, bei Ablehnung, Enthebung oder sonstigem Wegfall „eine andere Person“.
* **§ 80 Abs 2 und 3:** Zu bestellen ist „eine unbescholtene, verlässliche und geschäftskundige Person“, „die Kenntnisse im Insolvenzwesen hat“. Bei Unternehmen braucht sie auch „ausreichende Fachkenntnisse des Wirtschaftsrechts oder der Betriebswirtschaft“ oder ist „eine erfahrene Persönlichkeit des Wirtschaftslebens“; bei wirtschaftlich bedeutenden Unternehmen ist „eine im Insolvenzwesen besonders erfahrene Person“ nötig.
* **§ 80 Abs 5:** Verwalter „kann auch eine juristische Person oder eine eingetragene Personengesellschaft“ sein.
* **§ 80a Abs 3:** Jemanden, der nicht in der Insolvenzverwalterliste steht, kann das Gericht auswählen, wenn keine eingetragene Person die Anforderungen erfüllt, keine bereit ist oder „eine besser geeignete, zur Übernahme bereite Person“ nicht eingetragen ist.
* **§ 80b Abs 1:** Der Verwalter „muss vom Schuldner und von den Gläubigern unabhängig sein“. „Er darf kein naher Angehöriger (§ 32) und kein Konkurrent des Schuldners sein und auch nicht in einem vorangegangenen Reorganisationsverfahren Reorganisationsprüfer gewesen sein.“
* **§ 80b Abs 2:** Er hat Umstände, die seine Unabhängigkeit in Zweifel ziehen, „unverzüglich dem Gericht anzuzeigen“, jedenfalls die Vertretung oder Beratung des Schuldners in den letzten fünf Jahren, die eines Gläubigers „gegen den Schuldner“ in den letzten drei Jahren und die eines Konkurrenten.
* **§ 85:** Ein Stellvertreter hat den Verwalter „im Falle der Verhinderung zu vertreten“.
* **§ 86:** Besondere Verwalter kann das Gericht beigeben, wenn es „der Umfang des Geschäfts erfordert“ oder „dem Insolvenzverwalter die Unabhängigkeit gegenüber einem Gläubiger“ fehlt. Ein schon vorher bestellter Zwangsverwalter wird besonderer Verwalter, „wenn nicht überwiegende Gründe“ dagegen sprechen.
* **§ 87:** Enthoben wird „aus wichtigen Gründen von Amts wegen oder auf Antrag“. Beantragen können das der Schuldner, jedes Mitglied des Gläubigerausschusses und die Gläubigerversammlung. Vorher sind der Ausschuss „und, wenn tunlich, den Insolvenzverwalter zu vernehmen“.
* **§ 190 Abs 1:** Im Schuldenregulierungsverfahren ist „nicht zu bestellen, wenn dem Schuldner Eigenverwaltung zusteht“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 80 0/11, § 80a 0/0, § 80b 1/0, § 85 1/5, § 86 1/3, § 87 0/4; VwGH: § 80 2/75 (nicht ausgewertet); VfGH: § 80 0/0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. 8 Ob 75/15k, 8 Ob 99/21y, 8 Ob 97/10p, 8 Ob 49/08a, 8 Ob 131/13t, 8 Ob 26/90 und 5 Ob 315/86 sind im Volltext gelesen.

* **OGH 8 Ob 75/15k, RS0130251** (2015): Der mittlerweilige Stellvertreter eines Rechtsanwalts kann nicht zugleich dessen Insolvenzverwalter sein. Wer den Schuldner bisher vertreten oder beraten hat, ist »in der Regel nicht geeignet«. Mangelnde Unabhängigkeit »stellt ein Bestellungshindernis dar«. Den Bestellungsbeschluss kann anfechten, wer die Eröffnung anfechten kann, und der Verwalter.
* **OGH 8 Ob 99/21y** (2021): »Einzelnen Insolvenzgläubigern kommt bezüglich der Enthebung des Insolvenzverwalters hingegen kein Antragsrecht zu«; ihr Antrag gilt als Beschwerde nach § 84 Abs 3, über die unanfechtbar entschieden wird. Der Verwalter selbst kann den Antrag stellen (RS0065336).
* **OGH 8 Ob 49/08a** (zur KO, 2008): Weist das Gericht den Enthebungsantrag des Schuldners ab, kann dieser Rekurs erheben, weil ihm das Gesetz seit 2002 ein »ausdrückliches Antragsrecht« gibt; ältere Entscheidungen sind »überholt«. Wird enthoben, ohne vorher die Mitglieder des Gläubigerausschusses zu vernehmen, ist das Verfahren mangelhaft. Ebenso zum Rekurs 8 Ob 97/10p (2010).
* **OGH 8 Ob 131/13t, RS0129477** (2014): Anordnungen nach §§ 85 und 86 »sind daher gemäß § 84 Abs 3 IO (KO) unanfechtbar«.
* **OGH RS0065329** (zur KO, 1986): Ist zwischen Gericht und Verwalter »keine Vertrauensbasis mehr vorhanden«, ist die Abberufung zulässig.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP: Im Privatkonkurs genügt, ‚dass der Masseverwalter geschäftskundig ist‘. § 80a Abs 3 schafft ‚keinen Zwang, aus der Insolvenzverwalterliste einen Masseverwalter auszuwählen‘. Vertritt der Verwalter einen Gläubiger gegen den Schuldner, ‚so fehlt ihm die Unabhängigkeit‘. Statt der Enthebung kommt gegenüber einem Gläubiger ‚auch die Bestellung eines besonderen Verwalters in Betracht‘.

## Befunde

* **Einzelne Gläubiger können den Verwalter nicht absetzen lassen** (`io_enthebung_antrag`): Sie können sich beim Gericht beschweren oder die Gläubigerversammlung dafür gewinnen.
* **Der Schuldner kann die Enthebung beantragen** (`io_enthebung_antrag`), braucht aber einen wichtigen Grund.
* **Der frühere Anwalt des Schuldners scheidet meist aus** (`io_verwalter_unabhaengig`); melden muss er die Vertretung fünf Jahre lang (`io_verwalter_anzeigepflicht`).
* **Frühere Vertretung eines Gläubigers zählt nur, wenn sie sich gegen den Schuldner richtete** (`io_verwalter_anzeigepflicht`), sonst nur bei Zweifeln an der Unabhängigkeit.
* **Im Privatkonkurs gibt es meist keinen Verwalter** (`io_verwalter_noetig`).

## Auslegung

* **Vertretung des Schuldners:** Nach 8 Ob 75/15k ist die Person „in der Regel“ ungeeignet. Ob ein Ausnahmefall vorliegt, entscheidet das Gericht: `offen`, nicht `nein`.
* **Vertretung eines Gläubigers gegen den Schuldner:** Die Unabhängigkeit fehlt nach den Materialien; Rechtsprechung dazu ist nicht gefunden. Stellt sich das erst nach der Bestellung heraus, kann das Gericht einen besonderen Verwalter beigeben, statt zu entheben (§ 86 Abs 1 Z 2).
* **Fünf und drei Jahre** (§ 80b Abs 2): zurückgerechnet mit `Grundlagen.DatumZurueck` vom Tag der Eröffnung; endete die Vertretung genau am Anfangstag, zählt sie noch mit (Lesart). Es zählt nur der Zeitablauf, ein freier Tag verschiebt nichts.
* **Rekurs des Verwalters:** Dass er sich gegen die Abweisung seines eigenen Enthebungsantrags wehren kann, ist aus seinem Antragsrecht gefolgert (wie 8 Ob 49/08a beim Schuldner). Ob er eine Anordnung nach §§ 85, 86 anfechten kann, ist `offen`, weil er gegen Weisungen nach § 84 ein Rekursrecht hat (RS0114471, `IO.Verwalterpflichten`).
* **Sanierungsverfahren mit Eigenverwaltung:** Auch dort ist ein Insolvenzverwalter bestellt, der Sanierungsverwalter.

## Zeitlicher Bereich

* **Personengesellschaft als Verwalter** (§ 80 Abs 5): seit 23. Mai 2019 (`NOR40214126`, davor `NOR40117937`). Eine Übergangsregel ist nicht gefunden; das Modell stellt auf den Tag der Bestellung ab.
* **Meldepflicht für die Personen hinter einer Personengesellschaft** (§ 80b Abs 3): seit 17. Juli 2021 (§ 283 Abs 1, ohne eigene Übergangsregel; davor `NOR40118462`). Das Modell stellt auf den Tag der Anzeige ab.
* Die übrigen Regeln gelten so für Verfahren ab 1. Juli 2010; davor galt die Konkursordnung. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Auswahl unter mehreren geeigneten Personen (§ 80a Abs 1 und 2, Ermessen), Bestellungsurkunde, Anfragen bei Behörden, Erörterung in der Gläubigerversammlung, Entlohnung bei Wechsel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80, 80a, 80b, 85, 86, 87 IO (Bestellung, Unabhängigkeit, Stellvertreter, besondere Verwalter, Enthebung), OGH 8 Ob 75/15k, 8 Ob 99/21y, 8 Ob 131/13t | `io_verwalter_noetig`, `io_verwalter_geeignet`, `io_verwalter_rechtsform`, `io_verwalter_ohne_liste`, `io_verwalter_unabhaengig`, `io_verwalter_anzeigepflicht`, `io_verwalter_stellvertreter`, `io_besonderer_verwalter`, `io_zwangsverwalter_im_konkurs`, `io_enthebung_antrag`, `io_enthebung_entscheidung`, `io_verwalter_rekurs`

namespace AustrianLawLean.IO.Verwalterbestellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (ausschussOderGericht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wird ein Verwalter bestellt? (§ 80 Abs 1, § 190 Abs 1) -/

/-- Das Insolvenzverfahren. -/
inductive Verfahren where
  /-- Konkursverfahren. -/
  | konkurs
  /-- Sanierungsverfahren, mit oder ohne Eigenverwaltung. -/
  | sanierung
  /-- Schuldenregulierungsverfahren. `eigenverwaltung`: Der Schuldner verwaltet selbst. `nachOffenkundigkeit`: Ein Gläubiger hat es nach Bekanntmachung der offenkundigen Zahlungsunfähigkeit beantragt. `vorschussErlegt`: Dieser Gläubiger hat den Vorschuss für die Entlohnung erlegt. -/
  | schuldenregulierung (eigenverwaltung nachOffenkundigkeit vorschussErlegt : Bool)
  deriving DecidableEq, Repr

/-- § 80 Abs 1 mit § 190 Abs 1: Hat das Gericht einen Insolvenzverwalter zu bestellen? Fällt er weg, gilt dasselbe für den Nachfolger.
    * @key p80/abs1/satz1
    * @key p80/abs1/satz2 -/
def verwalterBestellen : Verfahren → Ausgang
  | .konkurs | .sanierung => .besteht
  | .schuldenregulierung eigenverwaltung nachOffenkundigkeit vorschussErlegt =>
    if eigenverwaltung || (nachOffenkundigkeit && !vorschussErlegt) then .ausgeschlossen else .besteht

/-- Im Privatkonkurs mit Eigenverwaltung nicht; auf Antrag eines Gläubigers nach der Bekanntmachung nur gegen Vorschuss. -/
theorem io_verwalter_noetig :
    verwalterBestellen .konkurs = .besteht ∧ verwalterBestellen .sanierung = .besteht ∧ verwalterBestellen (.schuldenregulierung true false false) = .ausgeschlossen ∧ verwalterBestellen (.schuldenregulierung false false false) = .besteht ∧ verwalterBestellen (.schuldenregulierung false true false) = .ausgeschlossen ∧ verwalterBestellen (.schuldenregulierung false true true) = .besteht ∧ verwalterBestellen (.schuldenregulierung true true true) = .ausgeschlossen := by
  decide

/-! ## Wer bestellt werden kann (§ 80 Abs 2, 3 und 5, § 80a) -/

/-- Was die Person mitbringt. -/
structure Eignung where
  /-- Unbescholten. -/
  unbescholten : Wertung
  /-- Verlässlich. -/
  verlaesslich : Wertung
  /-- Geschäftskundig. -/
  geschaeftskundig : Wertung
  /-- Kenntnisse im Insolvenzwesen. -/
  insolvenzkenntnisse : Wertung
  /-- Ausreichende Fachkenntnisse des Wirtschaftsrechts. -/
  wirtschaftsrecht : Wertung
  /-- Ausreichende Fachkenntnisse der Betriebswirtschaft. -/
  betriebswirtschaft : Wertung
  /-- Erfahrene Persönlichkeit des Wirtschaftslebens. -/
  persoenlichkeit : Wertung
  /-- Im Insolvenzwesen besonders erfahren. -/
  besondersErfahren : Wertung
  deriving DecidableEq, Repr

/-- Wen das Verfahren betrifft. -/
inductive Betroffen where
  /-- Kein Unternehmen, etwa einen Verbraucher. -/
  | keinUnternehmen
  /-- Ein Unternehmen; ob es wegen Größe, Standort oder Verflechtungen von wirtschaftlicher Bedeutung ist. -/
  | unternehmen (bedeutend : Wertung)
  deriving DecidableEq, Repr

/-- § 80 Abs 2 und 3: Erfüllt die Person die Voraussetzungen? Für einen Stellvertreter gilt dasselbe (§ 85 Satz 2).
    * @key p80/abs2
    * @key p80/abs3/satz1
    * @key p80/abs3/satz2
    * @key p85/t1/satz2
    * @nicht-modelliert p80/abs3/satz3: Auskünfte der Behörden und Interessenvertretungen.
    * @nicht-modelliert p80/abs4: Bestellungsurkunde.
    * @nicht-modelliert p80a/abs1/satz1: Auswahl der für den Einzelfall geeigneten Person.
    * @nicht-modelliert p80a/abs1/satz2: Kanzleiorganisation, Ausstattung, Belastung.
    * @nicht-modelliert p80a/abs2/satz1: Weitere Umstände der Auswahl.
    * @nicht-modelliert p80a/abs2/z1: Besondere Kenntnisse.
    * @nicht-modelliert p80a/abs2/z2: Bisherige Tätigkeit als Insolvenzverwalter.
    * @nicht-modelliert p80a/abs2/z3: Berufserfahrung. -/
def geeignet (b : Betroffen) (e : Eignung) : Wertung :=
  let allgemein := ((e.unbescholten.und e.verlaesslich).und e.geschaeftskundig).und e.insolvenzkenntnisse
  match b with
  | .keinUnternehmen => allgemein
  | .unternehmen bedeutend =>
    (allgemein.und ((e.wirtschaftsrecht.oder e.betriebswirtschaft).oder e.persoenlichkeit)).und (bedeutend.nicht.oder e.besondersErfahren)

/-- Im Privatkonkurs genügen die allgemeinen Voraussetzungen; beim Unternehmen braucht es eine der drei Fachkompetenzen, beim bedeutenden auch besondere Erfahrung. -/
theorem io_verwalter_geeignet :
    let e : Eignung := ⟨.ja, .ja, .ja, .ja, .nein, .nein, .nein, .nein⟩
    geeignet .keinUnternehmen e = .ja ∧ geeignet (.unternehmen .nein) e = .nein ∧ geeignet (.unternehmen .nein) { e with wirtschaftsrecht := .ja } = .ja ∧ geeignet (.unternehmen .nein) { e with betriebswirtschaft := .ja } = .ja ∧ geeignet (.unternehmen .nein) { e with persoenlichkeit := .ja } = .ja ∧
    geeignet (.unternehmen .ja) { e with wirtschaftsrecht := .ja } = .nein ∧ geeignet (.unternehmen .ja) { e with wirtschaftsrecht := .ja, besondersErfahren := .ja } = .ja ∧ geeignet (.unternehmen .offen) { e with wirtschaftsrecht := .ja } = .offen ∧
    geeignet .keinUnternehmen { e with unbescholten := .nein } = .nein ∧ geeignet .keinUnternehmen { e with verlaesslich := .nein } = .nein ∧ geeignet .keinUnternehmen { e with geschaeftskundig := .nein } = .nein ∧ geeignet .keinUnternehmen { e with insolvenzkenntnisse := .nein } = .nein := by
  decide

/-- Rechtsform des Verwalters. -/
inductive Verwalterform where
  /-- Ein Mensch. -/
  | mensch
  /-- Eine juristische Person, etwa eine Rechtsanwalts-GmbH. -/
  | juristischePerson
  /-- Eine eingetragene Personengesellschaft. -/
  | personengesellschaft
  deriving DecidableEq, Repr

/-- § 80 Abs 5: Kann der Verwalter diese Rechtsform haben? `none`: Personengesellschaft vor dem 23. Mai 2019, von der § 80 damals schwieg.
    * @key p80/abs5/satz1
    * @nicht-modelliert p80/abs5/satz2: Bekanntgabe, wer sie vertritt. -/
def rechtsformZulaessig (bestellung : Datum) : Verwalterform → Option Bool
  | .mensch | .juristischePerson => some true
  | .personengesellschaft => if Datum.lt bestellung ⟨2019, 5, 23⟩ then none else some true

/-- Personengesellschaft ab 23. Mai 2019. -/
theorem io_verwalter_rechtsform :
    rechtsformZulaessig ⟨2027, 1, 4⟩ .mensch = some true ∧ rechtsformZulaessig ⟨2010, 7, 1⟩ .juristischePerson = some true ∧ rechtsformZulaessig ⟨2019, 5, 22⟩ .personengesellschaft = none ∧ rechtsformZulaessig ⟨2019, 5, 23⟩ .personengesellschaft = some true := by
  decide

/-- § 80a Abs 3: Kann das Gericht jemanden auswählen, der nicht in der Insolvenzverwalterliste steht? Eine der drei Voraussetzungen genügt.
    * @key p80a/abs3 -/
def ausserhalbDerListe (keineErfuelltAnforderungen keineBereit besserGeeignetUndBereit : Wertung) : Ausgang :=
  folgeWenn ((keineErfuelltAnforderungen.oder keineBereit).oder besserGeeignetUndBereit)

/-- Jeder Grund für sich. -/
theorem io_verwalter_ohne_liste :
    ausserhalbDerListe .ja .nein .nein = .besteht ∧ ausserhalbDerListe .nein .ja .nein = .besteht ∧ ausserhalbDerListe .nein .nein .ja = .besteht ∧ ausserhalbDerListe .nein .nein .nein = .nichtGeregelt ∧ ausserhalbDerListe .nein .nein .offen = .offen := by
  decide

/-! ## Unabhängigkeit (§ 80b) -/

/-- Was gegen die Unabhängigkeit sprechen kann. -/
inductive Naehe where
  /-- Naher Angehöriger des Schuldners (§ 32). -/
  | naherAngehoeriger
  /-- Konkurrent des Schuldners. -/
  | konkurrent
  /-- Reorganisationsprüfer im vorangegangenen Reorganisationsverfahren. -/
  | reorganisationspruefer
  /-- Mittlerweiliger Stellvertreter des Schuldners als Rechtsanwalt. -/
  | mittlerweiligerStellvertreter
  /-- Vertritt oder berät den Schuldner oder tat es in den letzten fünf Jahren. -/
  | vertrittSchuldner
  /-- Vertritt einen Gläubiger gegen den Schuldner. -/
  | vertrittGlaeubigerGegenSchuldner
  /-- Etwas anderes; ob es die Unabhängigkeit beeinträchtigt. -/
  | anderes (beeintraechtigt : Wertung)
  deriving DecidableEq, Repr

/-- § 80b Abs 1: Ist die Person trotz dieser Umstände unabhängig? Bei `nein` darf sie nicht bestellt werden.
    * @key p80b/abs1/satz1
    * @key p80b/abs1/satz2 -/
def unabhaengig (umstaende : List Naehe) : Wertung :=
  (umstaende.map (fun n => match n with
    | .naherAngehoeriger | .konkurrent | .reorganisationspruefer | .mittlerweiligerStellvertreter | .vertrittGlaeubigerGegenSchuldner => .nein
    | .vertrittSchuldner => .offen
    | .anderes b => b.nicht)).foldr Wertung.und .ja

/-- Ein Hindernis genügt. Beim früheren Anwalt des Schuldners fehlt die Unabhängigkeit in der Regel; Ausnahmen prüft das Gericht. -/
theorem io_verwalter_unabhaengig :
    unabhaengig [] = .ja ∧ ([Naehe.naherAngehoeriger, .konkurrent, .reorganisationspruefer, .mittlerweiligerStellvertreter, .vertrittGlaeubigerGegenSchuldner].all (fun n => unabhaengig [.anderes .nein, n] = .nein)) = true ∧ unabhaengig [.vertrittSchuldner] = .offen ∧ unabhaengig [.anderes .ja] = .nein ∧ unabhaengig [.anderes .nein] = .ja := by
  decide

/-- Wen der Verwalter vertritt, berät oder früher vertreten hat. -/
inductive Mandat where
  /-- Z 1: den Schuldner, dessen nahe Angehörige oder organschaftliche Vertreter. -/
  | schuldnerseite
  /-- Z 2: einen Gläubiger; ob gegen den Schuldner. -/
  | glaeubiger (gegenSchuldner : Bool)
  /-- Z 3: einen unmittelbaren Konkurrenten oder vom Verfahren wesentlich Betroffenen. -/
  | konkurrentOderBetroffener
  /-- Jemand anderen. -/
  | anderer
  deriving DecidableEq, Repr

/-- Wer das Mandat hat. -/
inductive Traeger where
  /-- Der Verwalter selbst. -/
  | verwalter
  /-- Ein Gesellschafter, Vertreter oder maßgeblich Beteiligter des Verwalters mit dieser Rechtsform. -/
  | personHinter (form : Verwalterform)
  deriving DecidableEq, Repr

/-- § 80b Abs 2 und 3: Ist das Mandat dem Gericht anzuzeigen? `bis`: letzter Tag des Mandats, `none` wenn es noch läuft. `zweifel`: Es ist auch sonst geeignet, die Unabhängigkeit in Zweifel zu ziehen. `anzeige`: Tag, an dem über die Anzeige zu entscheiden ist.
    * @key p80b/abs2/satz1
    * @key p80b/abs2/satz2
    * @key p80b/abs2/z1
    * @key p80b/abs2/z2
    * @key p80b/abs2/z3
    * @key p80b/abs3
    * @nicht-modelliert p80b/abs4: Erörterung in der Gläubigerversammlung. -/
def anzeigen (eroeffnung anzeige : Datum) (t : Traeger) (m : Mandat) (bis : Option Datum) (zweifel : Wertung) : Ausgang :=
  let innerhalb := fun monate => match bis with
    | none => true
    | some b => Datum.le (monateZurueck eroeffnung monate) b
  let katalog := match m with
    | .schuldnerseite => innerhalb 60
    | .glaeubiger gegenSchuldner => bis.isNone || (gegenSchuldner && innerhalb 36)
    | .konkurrentOderBetroffener => bis.isNone
    | .anderer => false
  let erfasst := match t with
    | .verwalter | .personHinter .juristischePerson => true
    | .personHinter .personengesellschaft => Datum.le ⟨2021, 7, 17⟩ anzeige
    | .personHinter .mensch => false
  folgeWenn ((Wertung.ofBool (katalog && erfasst)).oder zweifel)

/-- Eröffnung am 1. März 2027. Den Schuldner bis 1. März 2022 vertreten: anzeigen, bis 28. Februar 2022: nicht mehr. Einen Gläubiger gegen den Schuldner: drei Jahre; gegen Dritte nur, solange das Mandat läuft. Bei Zweifeln immer. -/
theorem io_verwalter_anzeigepflicht :
    let a := fun m b z => anzeigen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .verwalter m b z
    a .schuldnerseite none .nein = .besteht ∧ a .schuldnerseite (some ⟨2022, 3, 1⟩) .nein = .besteht ∧ a .schuldnerseite (some ⟨2022, 2, 28⟩) .nein = .nichtGeregelt ∧ a .schuldnerseite (some ⟨2022, 2, 28⟩) .ja = .besteht ∧
    a (.glaeubiger true) (some ⟨2024, 3, 1⟩) .nein = .besteht ∧ a (.glaeubiger true) (some ⟨2024, 2, 29⟩) .nein = .nichtGeregelt ∧ a (.glaeubiger false) none .nein = .besteht ∧ a (.glaeubiger false) (some ⟨2027, 2, 1⟩) .nein = .nichtGeregelt ∧
    a .konkurrentOderBetroffener none .nein = .besteht ∧ a .konkurrentOderBetroffener (some ⟨2027, 2, 1⟩) .nein = .nichtGeregelt ∧ a .anderer none .nein = .nichtGeregelt ∧ a .anderer none .offen = .offen ∧
    anzeigen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ (.personHinter .juristischePerson) .schuldnerseite none .nein = .besteht ∧ anzeigen ⟨2021, 7, 1⟩ ⟨2021, 7, 17⟩ (.personHinter .personengesellschaft) .schuldnerseite none .nein = .besteht ∧ anzeigen ⟨2021, 7, 1⟩ ⟨2021, 7, 16⟩ (.personHinter .personengesellschaft) .schuldnerseite none .nein = .nichtGeregelt ∧ anzeigen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ (.personHinter .mensch) .schuldnerseite none .nein = .nichtGeregelt := by
  decide

/-! ## Stellvertreter und besondere Verwalter (§§ 85, 86) -/

/-- § 85 Satz 1: Darf der Stellvertreter für den Verwalter handeln? Nur, wenn einer bestellt und der Verwalter verhindert ist.
    * @key p85/t1/satz1 -/
def stellvertreterHandelt (bestellt : Bool) (verhindert : Wertung) : Ausgang := folgeWenn ((Wertung.ofBool bestellt).und verhindert)

/-- Bei Verhinderung ja, sonst sagt § 85 nichts. -/
theorem io_verwalter_stellvertreter :
    stellvertreterHandelt true .ja = .besteht ∧ stellvertreterHandelt true .nein = .nichtGeregelt ∧ stellvertreterHandelt false .ja = .nichtGeregelt ∧ stellvertreterHandelt true .offen = .offen := by
  decide

/-- Warum ein besonderer Verwalter nötig sein soll. -/
inductive Anlass where
  /-- Bestimmter Zweig, etwa ein Zinshaus, oder einzelne Tätigkeit, etwa Ansprüche vieler Arbeitnehmer; ob der Umfang des Geschäfts es erfordert. -/
  | umfang (erforderlich : Wertung)
  /-- Dem Verwalter fehlt die Unabhängigkeit gegenüber einem Gläubiger. -/
  | gegenueberGlaeubiger
  /-- Ihm fehlt die Unabhängigkeit gegenüber dem Schuldner. -/
  | gegenueberSchuldner
  deriving DecidableEq, Repr

/-- § 86 Abs 1: Kann das Gericht einen besonderen Verwalter beigeben? Fehlt die Unabhängigkeit gegenüber dem Schuldner, sieht § 86 das nicht vor; dann bleibt die Enthebung (§ 87).
    * @key p86/abs1/satz1
    * @key p86/abs1/z1/satz1
    * @key p86/abs1/z1/lita
    * @key p86/abs1/z1/litb
    * @key p86/abs1/z2
    * @nicht-modelliert p86/abs1/s1: Rechte und Pflichten im eigenen Geschäftskreis wie der Insolvenzverwalter. -/
def besondererVerwalter : Anlass → Ausgang
  | .umfang erforderlich => folgeWenn erforderlich
  | .gegenueberGlaeubiger => .besteht
  | .gegenueberSchuldner => .nichtGeregelt

/-- Alle Anlässe. -/
theorem io_besonderer_verwalter :
    besondererVerwalter (.umfang .ja) = .besteht ∧ besondererVerwalter (.umfang .nein) = .nichtGeregelt ∧ besondererVerwalter (.umfang .offen) = .offen ∧ besondererVerwalter .gegenueberGlaeubiger = .besteht ∧ besondererVerwalter .gegenueberSchuldner = .nichtGeregelt := by
  decide

/-- Was bei einer Zwangsverwaltung mit den Ämtern geschieht. -/
inductive Aemter where
  /-- Der Zwangsverwalter ist zum besonderen Verwalter zu bestellen. -/
  | zwangsverwalterWirdBesondererVerwalter
  /-- Eine andere Person kann besonderer Verwalter werden. -/
  | anderePerson
  /-- Der besondere Verwalter wird in der Regel auch Zwangsverwalter. -/
  | besondererVerwalterWirdZwangsverwalter
  /-- § 86 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 86 Abs 2 und 3: `erwirkt`: Tag, an dem die Zwangsverwaltung erwirkt wurde. `gegengruende`: Überwiegende Gründe sprechen für eine andere Person. `besondererBestellt`: Es gibt schon einen besonderen Verwalter. `none`: Die Gründe sind ungeklärt, oder die Zwangsverwaltung wurde am Tag der Eröffnung erwirkt.
    * @key p86/abs2
    * @key p86/abs3 -/
def zwangsverwaltung (erwirkt eroeffnung : Datum) (gegengruende : Wertung) (besondererBestellt : Bool) : Option Aemter :=
  if Datum.lt erwirkt eroeffnung then
    match gegengruende with
    | .nein => some .zwangsverwalterWirdBesondererVerwalter
    | .ja => some .anderePerson
    | .offen => none
  else if Datum.lt eroeffnung erwirkt then some (if besondererBestellt then .besondererVerwalterWirdZwangsverwalter else .nichtGeregelt)
  else none

/-- Zwangsverwaltung vor und nach der Eröffnung am 1. März 2027. -/
theorem io_zwangsverwalter_im_konkurs :
    let z := fun d => zwangsverwaltung d ⟨2027, 3, 1⟩
    z ⟨2027, 2, 28⟩ .nein false = some .zwangsverwalterWirdBesondererVerwalter ∧ z ⟨2027, 2, 28⟩ .ja false = some .anderePerson ∧ z ⟨2027, 2, 28⟩ .offen false = none ∧ z ⟨2027, 3, 2⟩ .nein true = some .besondererVerwalterWirdZwangsverwalter ∧ z ⟨2027, 3, 2⟩ .nein false = some .nichtGeregelt ∧ z ⟨2027, 3, 1⟩ .nein true = none := by
  decide

/-! ## Enthebung (§ 87) -/

/-- Wer die Enthebung verlangt. -/
inductive Antragsteller where
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein Mitglied des Gläubigerausschusses. -/
  | ausschussmitglied
  /-- Die Gläubigerversammlung. `erste`: Es ist die erste. `dafuerEinberufen`: Sie wurde mit diesem Gegenstand einberufen. -/
  | glaeubigerversammlung (erste dafuerEinberufen : Bool)
  /-- Der Verwalter selbst (RS0065336). -/
  | verwalter
  /-- Ein einzelner Insolvenzgläubiger. -/
  | einzelnerGlaeubiger
  deriving DecidableEq, Repr

/-- § 87 Abs 2: Kann diese Person oder Versammlung die Enthebung beantragen?
    * @key p87/abs2/satz1
    * @key p87/abs2/satz2
    * @nicht-modelliert p87/abs2/satz3: Begründung des Antrags. -/
def enthebungsantrag : Antragsteller → Ausgang
  | .schuldner | .ausschussmitglied | .verwalter => .besteht
  | .glaeubigerversammlung erste dafuerEinberufen => if erste || dafuerEinberufen then .besteht else .ausgeschlossen
  | .einzelnerGlaeubiger => .ausgeschlossen

/-- Der einzelne Gläubiger nicht, die spätere Gläubigerversammlung nur, wenn der Punkt angekündigt war. -/
theorem io_enthebung_antrag :
    enthebungsantrag .schuldner = .besteht ∧ enthebungsantrag .ausschussmitglied = .besteht ∧ enthebungsantrag .verwalter = .besteht ∧ enthebungsantrag .einzelnerGlaeubiger = .ausgeschlossen ∧ enthebungsantrag (.glaeubigerversammlung true false) = .besteht ∧ enthebungsantrag (.glaeubigerversammlung false true) = .besteht ∧ enthebungsantrag (.glaeubigerversammlung false false) = .ausgeschlossen := by
  decide

/-- Ob das Gericht entheben kann. -/
inductive Enthebung where
  /-- Es kann entheben. -/
  | moeglich
  /-- Zuerst sind Ausschuss oder Verwalter zu vernehmen. -/
  | zuerstVernehmen
  /-- Es fehlt ein wichtiger Grund. -/
  | keinGrund
  /-- Ob ein wichtiger Grund vorliegt, ist offen. -/
  | grundOffen
  deriving DecidableEq, Repr

/-- § 87 Abs 1 und 3: `ausschussVernommen`: `none`, wenn es keinen Gläubigerausschuss gibt; dann hat das Gericht seine Aufgaben (§ 90). `verwalterVernommen`; `tunlich`: ob seine Vernehmung möglich und sinnvoll ist. Auch ohne Antrag, von Amts wegen.
    * @key p87/abs1
    * @key p87/abs3 -/
def enthebung (wichtigerGrund : Wertung) (ausschussVernommen : Option Bool) (verwalterVernommen tunlich : Bool) : Enthebung :=
  match wichtigerGrund with
  | .nein => .keinGrund
  | .offen => .grundOffen
  | .ja => if ausschussOderGericht ausschussVernommen true && (verwalterVernommen || !tunlich) then .moeglich else .zuerstVernehmen

/-- Mit Grund und nach den nötigen Vernehmungen. -/
theorem io_enthebung_entscheidung :
    enthebung .ja (some true) true true = .moeglich ∧ enthebung .ja none true true = .moeglich ∧ enthebung .ja (some false) true true = .zuerstVernehmen ∧ enthebung .ja (some true) false true = .zuerstVernehmen ∧ enthebung .ja (some true) false false = .moeglich ∧ enthebung .nein (some true) true true = .keinGrund ∧ enthebung .offen none true true = .grundOffen := by
  decide

/-! ## Rekurs -/

/-- Beschlüsse über den Verwalter. -/
inductive Beschluss where
  /-- Bestellung des Verwalters. -/
  | bestellung
  /-- Abweisung eines Antrags auf Enthebung. -/
  | enthebungAbgewiesen
  /-- Bestellung oder Ablehnung eines Stellvertreters oder besonderen Verwalters. -/
  | stellvertreterOderBesonderer
  deriving DecidableEq, Repr

/-- Wer sich gegen den Beschluss wehren will. -/
inductive Rekurswerber where
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein einzelner Gläubiger mit bescheinigter Forderung. -/
  | einzelnerGlaeubiger
  /-- Der Verwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- Kann diese Person Rekurs erheben? Nach 8 Ob 75/15k, 8 Ob 99/21y, 8 Ob 49/08a und 8 Ob 131/13t. Eine eigene Bestimmung dazu gibt es nur in § 84 Abs 3. -/
def rekurs : Beschluss → Rekurswerber → Ausgang
  | .bestellung, _ => .besteht
  | .enthebungAbgewiesen, .einzelnerGlaeubiger => .ausgeschlossen
  | .enthebungAbgewiesen, .schuldner | .enthebungAbgewiesen, .verwalter => .besteht
  | .stellvertreterOderBesonderer, .verwalter => .offen
  | .stellvertreterOderBesonderer, .schuldner | .stellvertreterOderBesonderer, .einzelnerGlaeubiger => .ausgeschlossen

/-- Alle Paare. -/
theorem io_verwalter_rekurs :
    rekurs .bestellung .schuldner = .besteht ∧ rekurs .bestellung .einzelnerGlaeubiger = .besteht ∧ rekurs .bestellung .verwalter = .besteht ∧ rekurs .enthebungAbgewiesen .schuldner = .besteht ∧ rekurs .enthebungAbgewiesen .einzelnerGlaeubiger = .ausgeschlossen ∧ rekurs .enthebungAbgewiesen .verwalter = .besteht ∧
    rekurs .stellvertreterOderBesonderer .schuldner = .ausgeschlossen ∧ rekurs .stellvertreterOderBesonderer .einzelnerGlaeubiger = .ausgeschlossen ∧ rekurs .stellvertreterOderBesonderer .verwalter = .offen := by
  decide

end AustrianLawLean.IO.Verwalterbestellung
