import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Kostendeckendes Vermögen, Kostenvorschuss und Rekurs (§§ 71 bis 71d IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 71 (`NOR40117931`), § 71a (`NOR40118450`), § 71b (`NOR40117932`), § 71c (`NOR40118451`), § 71d (`NOR40117933`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 72 (`NOR40118452`), § 72a (`NOR40118453`), § 72d (`NOR40118027`), § 183 (`NOR40194007`), § 183a (`NOR40233192`), § 183b (`NOR40233193`).

* **§ 71 Abs 1 und 2:** Nötig ist Vermögen, das „zumindest ausreicht, um die Anlaufkosten des Insolvenzverfahrens zu decken“. Es „muß weder sofort noch ohne Aufwand verwertbar sein“.
* **§ 71a Abs 1:** Fehlt es, ist „dennoch zu eröffnen, wenn der Antragsteller auf Anordnung des Gerichts innerhalb einer bestimmten Frist einen von diesem zu bestimmenden Betrag zur Deckung der Kosten vorschußweise erlegt“. Das Gericht kann den Vorschuss „auch dann fordern, wenn das Vermögen in einem Anfechtungsanspruch oder sonstigen Ansprüchen und Forderungen besteht“.
* **§ 71a Abs 2 und 3:** Kommt der Vorschuss nicht rechtzeitig, ist der Antrag „mangels kostendeckenden Vermögens abzuweisen“. Zurück gibt es ihn „nur als Masseforderung“.
* **§ 71b Abs 1:** Wer „binnen sechs Monaten nach öffentlicher Bekanntmachung der Rechtskraft“ neu beantragt, hat „zu bescheinigen, dass nunmehr Vermögen vorhanden ist, oder sich bereit zu erklären, einen Kostenvorschuss nach § 71a zu erlegen“.
* **§ 71c:** Anfechten können den Beschluss alle Personen, „deren Rechte dadurch berührt werden“, und die Gläubigerschutzverbände. Rechtsmittel gegen die Eröffnung „haben keine aufschiebende Wirkung“.
* **§ 71d Abs 1:** Den Vorschuss kann man von jedem verlangen, der zum Antrag verpflichtet war „und die den Antrag schuldhaft nicht gestellt hat“. „Der Anspruch verjährt in drei Jahren nach Aufhebung des Insolvenzverfahrens.“
* **§ 71d Abs 2:** Unabhängig davon von jeder Person, „die gemäß § 72a oder § 72d zur Leistung eines Kostenvorschusses verpflichtet gewesen wäre“.

* **§ 72 Abs 1 und 2, § 72d:** Bei einer juristischen Person ist „auch dann zu eröffnen“, wenn die organschaftlichen Vertreter den Betrag erlegen oder „feststeht, daß die organschaftlichen Vertreter über Vermögen verfügen, das zur Deckung der Kosten ausreicht“. Der Antrag des Gläubigers ist „erst dann nach § 71a Abs. 2 abzuweisen“, wenn beides fehlt. Dasselbe gilt für einen Gesellschafter mit mehr als 50 %.
* **§ 183 Abs 1, § 183a:** Legt ein Mensch ein genaues Vermögensverzeichnis und einen zulässigen Zahlungsplan vor und bescheinigt er, „dass seine Einkünfte die Kosten des Verfahrens voraussichtlich decken werden“, ist der Antrag „aus diesem Grund nicht abzuweisen“; ebenso der Antrag eines Gläubigers „nach öffentlicher Bekanntmachung der offenkundigen Zahlungsunfähigkeit“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 71 3/34, § 71a 0/4, § 71b 0/6, § 71c 6/4, § 71d 1/0; VwGH: § 71 0/2; VfGH: § 71 0/0; je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet.

* **OGH RS0117184** (zur KO, zuletzt 2004): »Erst in fernerer Zukunft verwertbare Einkünfte« sind kein Vermögen nach § 71 Abs 2; ein Mensch muss vor der Abweisung Gelegenheit zu einem Antrag nach § 183 bekommen.
* **OLG Graz RG0000025** (zur KO, zuletzt 2004): Der Vorschuss ist auch dann anzuordnen, wenn der Antragsteller vorweg erklärt, nicht zahlen zu wollen; ein Dritter könnte ihn erlegen.
* **LG für ZRS Graz 4 R 237/23m, RGZ0000099** (2024): Bei Schuldenregulierungsverfahren von Verbrauchern ab 1. Juli 2021 ist kostendeckendes Vermögen nur nötig, wenn die Eigenverwaltung zu entziehen und ein Verwalter zu bestellen ist.
* **OGH RS0059461** (zuletzt 2018): Die Rechtsmittelbefugnis »hinsichtlich des Eröffnungsbeschlusses« kommt grundsätzlich dem Schuldner und »den Gläubigern bescheinigter Konkursforderungen« zu; Gesellschaftern einer GmbH nur, wenn es weder Geschäftsführer noch Liquidatoren gibt.
* **OGH RS0065252** (zuletzt 2025): Auch ein Gläubiger, der bisher am Verfahren nicht beteiligt war, »sofern er in seinen Rechten beeinträchtigt wird«.
* **OLG Wien RW0001073** (2024): Gegen die Eröffnung nicht der antragstellende Gläubiger, der im Eröffnungsverfahren voll bezahlt wurde.
* **OLG Wien RW0000731** (2012): § 71d Abs 2 gilt nicht »gegenüber unbeschränkt haftenden Gesellschaftern einer Personengesellschaft«.

**Materialien** (Auslegungshilfe): ErläutRV 734 BlgNR XX. GP: Anlaufkosten sind ‚die bis zur Berichtstagsatzung auflaufenden Verfahrenskosten‘. Bei der Schätzung ist ‚vom Veräußerungswert auszugehen‘; Kosten der Verwertung sind abzuziehen. Der Vorschuss kann ‚von wem immer‘ erlegt werden. Zu § 71d muss kostendeckendes Vermögen nicht vorhanden gewesen sein.

## Befunde

* **Zahlt der Gläubiger den Vorschuss nicht, ist der Antrag gegen eine GmbH noch nicht verloren** (`io_gmbh_vorschuss_versaeumt`): Vorher kommen Geschäftsführer und Mehrheitsgesellschafter an die Reihe.
* **Bei Menschen ist fehlendes Geld oft kein Grund für eine Abweisung** (`io_mensch_ohne_deckung`).
* **Ein schwer verkäufliches Grundstück genügt** (`io_kostendeckung_faelle`), wenn nach den Kosten des Verkaufs genug bleibt.
* **Der Vorschuss ist nicht verloren, aber unsicher** (`io_vorschuss_rueckgriff`): Er kommt zuerst aus der Masse, sonst von einem Geschäftsführer, der den Antrag schuldhaft nicht gestellt hat.
* **Ein Rekurs stoppt das Verfahren nicht** (`io_rekurs_aufschiebend`).

## Auslegung

* **Vermögen nur aus Ansprüchen** (§ 71a Abs 1 letzter Satz): Das Gericht darf einen Vorschuss fordern, muss aber nicht: `kannVorschussTrotzDeckungFordern` ist eine Befugnis. Hat es ihn angeordnet, gilt auch hier Abs 2 (ErläutRV 734 BlgNR XX. GP).
* **Eröffnung trotz fehlender Deckung** (`trotzdemEroeffnen`): §§ 72, 72d, 183, 183a und 183b gehören zu eigenen Modulen; hier sind ihre Voraussetzungen Eingaben. Ist eine davon ungeklärt, sagt das Modell `ausnahmeKlaeren` und nicht `abweisen` (§ 72 Abs 2: „erst dann“; RS0117184). Ob das Gericht daneben schon einen Vorschuss anordnet, sagt es nicht.
* **OG, KG, Verlassenschaft:** § 72 spricht nur von juristischen Personen, und § 67 Abs 1 nennt Personengesellschaften und Verlassenschaften daneben. Für sie bleibt es bei § 71a.
* **Rekurs gegen die Abweisung:** RS0059461 und RW0001073 betreffen die Eröffnung. Das Modell überträgt sie auf die Abweisung (Analogie), weil § 71c Abs 1 für beide Beschlüsse dieselben Worte verwendet.
* **Verjährung für Abs 2** (§ 71d): Der Satz über die drei Jahre steht in Abs 1; ob er für Abs 2 gilt, sagt der Text nicht: nach drei Jahren `offen`.
* **Höhe nach § 71d Abs 2:** Verlangt werden kann der geleistete Betrag, begrenzt mit den 4.000 Euro des § 72a Abs 1, weil der Verpflichtete nur so viel hätte leisten müssen.
* **Drei Jahre „nach Aufhebung“:** gezählt ab dem Tag der Aufhebung; die Frist rückt am Ende nach `Grundlagen.MaterielleFrist`. Unterbrechung und Hemmung sind nicht berücksichtigt.
* **Sechs Monate** (§ 71b Abs 1): Der letzte Tag zählt mit. In dieser Zeit braucht der neue Antrag eine Grundlage; bis zu ihrem Ende muss niemand handeln. Das Modell liest sie deshalb als bloßen Zeitablauf, der auch an einem Sonntag oder Feiertag endet (wie `EO.Fristart78`, `Art78.zeitablauf`). Gegenlesart: § 126 Abs 2 ZPO nennt nur „das Ende einer Frist“; dann endete sie erst am nächsten Werktag.

## Zeitlicher Bereich

* §§ 71, 71b und 71d gelten so für Anträge nach dem 30. Juni 2010 (§ 273 Abs 3, `NOR40118062`). Der Rückgriff nach § 71d Abs 2 kam damit neu (davor `NOR12039487`): `rueckgriffOhneVerschulden` unterscheidet das. Die übrigen Regeln stammen aus BGBl. I Nr. 114/1997 und gelten in ihrer ersten Fassung seit 1. Oktober 1997 (§ 71 `NOR12039485`, § 71a `NOR12160331`, § 71b `NOR12160332`, § 71c `NOR12039486`).
* §§ 183a und 183b gelten für Verfahren, die nach dem 30. Juni 2021 eröffnet werden (§ 282 Abs 2, `NOR40233199`); ob sie schon gelten, ist Teil der Eingabe.

## Nicht modelliert

* Pflicht der Organe und des Mehrheitsgesellschafters zum Vorschuss und das Verfahren dazu (§§ 72a bis 72d: `IO.KostenvorschussOrgane`), Einzelheiten der §§ 183 bis 183b (hier Eingaben; `IO.PrivatinsolvenzKosten`), Kosten des Verwalters, Vernehmung und Verzeichnis (§ 71 Abs 4), Rekursfrist (§ 260), Verjährung durch Klage unterbrochen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71, 71a, 71b, 71c, 71d IO (Kostendeckung, Kostenvorschuss, neuer Antrag, Rekurs, Rückgriff), OGH RS0117184, RS0059461, OLG Graz RG0000025 | `io_kostendeckung_faelle`, `io_vorschuss_faelle`, `io_gmbh_vorschuss_versaeumt`, `io_mensch_ohne_deckung`, `io_neuer_antrag_nach_abweisung`, `io_rekurs_berechtigt`, `io_rekurs_aufschiebend`, `io_vorschuss_rueckgriff`, `io_rueckgriff_verjaehrung`, `io_rueckgriff_ohne_verschulden`, `io_loeschung_insolvenzdatei`

namespace AustrianLawLean.IO.Kostendeckung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Genug Vermögen? (§ 71) -/

/-- Ein Stück Vermögen des Schuldners. Beträge in Cent. -/
structure Vermoegensstueck where
  /-- Was der Verkauf oder die Einziehung bringt. -/
  erloes : Nat
  /-- Was Verkauf oder Einziehung kosten. -/
  kosten : Nat
  /-- Es ist erst in ferner Zukunft verwertbar, wie künftiges Einkommen (RS0117184). -/
  erstInFernerZukunft : Bool
  /-- Es ist ein Anfechtungsanspruch oder eine andere Forderung. -/
  anspruch : Bool
  deriving DecidableEq, Repr

/-- Was ein Stück zur Deckung beiträgt. -/
def Vermoegensstueck.beitrag (v : Vermoegensstueck) : Nat := if v.erstInFernerZukunft then 0 else v.erloes - v.kosten

/-- Summe der Beiträge. -/
def verfuegbar : List Vermoegensstueck → Nat
  | [] => 0
  | v :: vs => v.beitrag + verfuegbar vs

/-- § 71 Abs 1 und 2: Deckt das Vermögen die Anlaufkosten?
    * @key p71/abs1
    * @key p71/abs2/satz1
    * @key p71/abs2/satz2
    * @nicht-modelliert p71/abs3: Ermittlungen des Gerichts.
    * @nicht-modelliert p71/abs4/satz1: Vermögensverzeichnis bei der Einvernahme.
    * @nicht-modelliert p71/abs4/satz2: Auskunft über Anfechtungsansprüche. -/
def kostendeckend (anlaufkosten : Nat) (vs : List Vermoegensstueck) : Bool := decide (anlaufkosten ≤ verfuegbar vs)

/-- Anlaufkosten 4.000 Euro. Ein Grundstück um 9.000 Euro mit 5.000 Euro Verkaufskosten genügt gerade noch; künftiges Gehalt zählt nicht. -/
theorem io_kostendeckung_faelle :
    kostendeckend 400000 [⟨900000, 500000, false, false⟩] = true ∧ kostendeckend 400000 [⟨899999, 500000, false, false⟩] = false ∧ kostendeckend 1 [⟨2000000, 0, true, false⟩] = false ∧ kostendeckend 400000 [⟨200000, 0, false, false⟩, ⟨200000, 0, false, true⟩] = true := by
  decide

/-! ## Kostenvorschuss (§ 71a) -/

/-- Was mit dem Kostenvorschuss geschah. -/
inductive Vorschuss where
  /-- Das Gericht hat noch keinen angeordnet. -/
  | nichtAngeordnet
  /-- Angeordnet, die Frist läuft noch. -/
  | fristLaeuft
  /-- Rechtzeitig erlegt, vom Antragsteller oder von jemand anderem. -/
  | rechtzeitigErlegt
  /-- Nicht rechtzeitig erlegt. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- Wie es mit dem Antrag weitergeht, wenn ein Eröffnungsgrund vorliegt. -/
inductive Schritt where
  /-- Eröffnen. -/
  | eroeffnen
  /-- Das Gericht muss einen Kostenvorschuss anordnen. -/
  | vorschussAnordnen
  /-- Die Frist abwarten. -/
  | abwarten
  /-- Zuerst klären, ob trotz fehlender Deckung zu eröffnen ist (§§ 72, 72d, 183, 183a, 183b); abweisen darf das Gericht noch nicht. -/
  | ausnahmeKlaeren
  /-- Mangels kostendeckenden Vermögens abweisen. -/
  | abweisen
  deriving DecidableEq, Repr

/-- Was ein Mensch vorgelegt hat, damit sein Verfahren ohne Kostendeckung eröffnet wird. -/
structure Privatkonkurs where
  /-- § 183 Abs 1 Z 1: genaues, eigenhändig unterschriebenes Vermögensverzeichnis samt Bereitschaft, es vor Gericht zu unterfertigen. -/
  verzeichnis : Wertung
  /-- § 183 Abs 1 Z 2: zulässiger Zahlungsplan, Antrag auf Annahme und Bescheinigung, dass er ihn erfüllen wird. -/
  zahlungsplan : Wertung
  /-- § 183 Abs 1 Z 3: Bescheinigung, dass die Einkünfte die Kosten voraussichtlich decken. -/
  einkuenfte : Wertung
  /-- § 183a: Ein Gläubiger beantragt ein Schuldenregulierungsverfahren, nachdem die offenkundige Zahlungsunfähigkeit öffentlich bekannt gemacht wurde. -/
  offenkundigBekannt : Bool
  /-- § 183b: Schuldenregulierungsverfahren ab 1. Juli 2021 ohne Grund, dem Schuldner die Eigenverwaltung zu entziehen (`IO.PrivatinsolvenzKosten.kostenEgal`). -/
  kostenEgal : Wertung
  deriving DecidableEq, Repr

/-- Der Schuldner, soweit es für die Kosten auf ihn ankommt. -/
inductive Kostenschuldner where
  /-- Juristische Person, etwa GmbH. `erlegt`: Ein organschaftlicher Vertreter oder ein Gesellschafter mit mehr als 50 % erlegt den Vorschuss. `vermoegenSteht`: Es steht fest, dass eine dieser Personen genug Vermögen dafür hat. -/
  | juristischePerson (erlegt vermoegenSteht : Wertung)
  /-- Ein Mensch. -/
  | mensch (p : Privatkonkurs)
  /-- OG, KG oder Verlassenschaft. -/
  | andere
  deriving DecidableEq, Repr

/-- §§ 72, 72d, 183, 183a, 183b: Ist trotz fehlender Deckung zu eröffnen? Die Voraussetzungen sind Eingaben.
    * @key p72/abs1/satz1
    * @key p72/abs1/z1
    * @key p72/abs1/z2 -/
def trotzdemEroeffnen : Kostenschuldner → Wertung
  | .juristischePerson erlegt vermoegenSteht => erlegt.oder vermoegenSteht
  | .mensch p => (((p.verzeichnis.und p.zahlungsplan).und p.einkuenfte).oder (ofBool p.offenkundigBekannt)).oder p.kostenEgal
  | .andere => .nein

/-- § 71a Abs 1 letzter Satz: Darf das Gericht einen Vorschuss fordern, obwohl das Vermögen die Kosten deckt? Ja, wenn es ohne Ansprüche und Forderungen nicht reicht. Reicht das Vermögen gar nicht, gilt nicht dieser Satz, sondern `naechsterSchritt`: Dann muss das Gericht anordnen.
    * @key p71a/abs1/satz4 -/
def kannVorschussTrotzDeckungFordern (anlaufkosten : Nat) (vs : List Vermoegensstueck) : Bool :=
  kostendeckend anlaufkosten vs && !kostendeckend anlaufkosten (vs.filter (fun v => !v.anspruch))

/-- § 71a Abs 1 und 2: Nächster Schritt. Abgewiesen wird erst, wenn auch keine Ausnahme nach §§ 72, 72d, 183, 183a oder 183b greift.
    * @key p71a/abs1/satz1
    * @key p71a/abs2
    * @key p72/abs2
    * @nicht-modelliert p71a/abs1/satz2: Beschluss und Zustellung an die Gläubigerschutzverbände.
    * @nicht-modelliert p71a/abs1/satz3: Kein eigenes Rechtsmittel, keine Vollstreckung. -/
def naechsterSchritt (gedeckt : Bool) (s : Kostenschuldner) (v : Vorschuss) : Schritt :=
  match v, trotzdemEroeffnen s with
  | .rechtzeitigErlegt, _ | _, .ja => .eroeffnen
  | .fristLaeuft, _ => .abwarten
  | .nichtAngeordnet, w => if gedeckt then .eroeffnen else if w = .offen then .ausnahmeKlaeren else .vorschussAnordnen
  | .versaeumt, .offen => .ausnahmeKlaeren
  | .versaeumt, .nein => .abweisen

/-- Gegen eine KG: jeder Schritt; und ein Vermögen, das nur aus einem Anfechtungsanspruch besteht. -/
theorem io_vorschuss_faelle :
    let n := fun g v => naechsterSchritt g .andere v
    n true .nichtAngeordnet = .eroeffnen ∧ n false .nichtAngeordnet = .vorschussAnordnen ∧ n false .fristLaeuft = .abwarten ∧ n false .rechtzeitigErlegt = .eroeffnen ∧ n false .versaeumt = .abweisen ∧
    kannVorschussTrotzDeckungFordern 400000 [⟨900000, 0, false, true⟩] = true ∧ kannVorschussTrotzDeckungFordern 400000 [⟨900000, 0, false, false⟩] = false ∧ kannVorschussTrotzDeckungFordern 400000 [⟨100000, 0, false, true⟩] = false := by
  decide

/-- Der Gläubiger einer GmbH zahlt nicht: Eröffnet wird, wenn die Geschäftsführerin zahlt oder feststeht, dass sie oder die Mehrheitsgesellschafterin genug hat. Abgewiesen wird erst, wenn beides ausscheidet. -/
theorem io_gmbh_vorschuss_versaeumt :
    let n := fun e f v => naechsterSchritt false (.juristischePerson e f) v
    n .ja .nein .versaeumt = .eroeffnen ∧ n .nein .ja .versaeumt = .eroeffnen ∧ n .nein .offen .versaeumt = .ausnahmeKlaeren ∧ n .nein .nein .versaeumt = .abweisen ∧
    n .ja .nein .nichtAngeordnet = .eroeffnen ∧ n .offen .offen .nichtAngeordnet = .ausnahmeKlaeren ∧ n .nein .nein .nichtAngeordnet = .vorschussAnordnen ∧ n .offen .offen .fristLaeuft = .abwarten ∧ n .ja .nein .fristLaeuft = .eroeffnen := by
  decide

/-- Ein Mensch ohne Geld für die Kosten: Mit Verzeichnis, Zahlungsplan und ausreichendem Einkommen wird eröffnet, ebenso auf Antrag eines Gläubigers nach der Bekanntmachung und immer, wenn kein Grund besteht, ihm die Eigenverwaltung zu nehmen (§ 183b). Fehlt eine Unterlage, nicht; ist sie noch ungeklärt, bekommt er Gelegenheit dazu (RS0117184). -/
theorem io_mensch_ohne_deckung :
    let n := fun p => naechsterSchritt false (.mensch p) .versaeumt
    n ⟨.ja, .ja, .ja, false, .nein⟩ = .eroeffnen ∧ n ⟨.nein, .ja, .ja, false, .nein⟩ = .abweisen ∧ n ⟨.ja, .nein, .ja, false, .nein⟩ = .abweisen ∧ n ⟨.ja, .ja, .nein, false, .nein⟩ = .abweisen ∧ n ⟨.ja, .offen, .ja, false, .nein⟩ = .ausnahmeKlaeren ∧
    n ⟨.nein, .nein, .nein, true, .nein⟩ = .eroeffnen ∧ n ⟨.nein, .nein, .nein, false, .ja⟩ = .eroeffnen ∧ n ⟨.nein, .nein, .nein, false, .offen⟩ = .ausnahmeKlaeren := by
  decide

/-! ## Nach der Abweisung (§ 71b) -/

/-- § 71b Abs 1 Satz 3 und Abs 2: Genügt der neue Antrag den besonderen Anforderungen? `rechtskraftBekannt`: Tag, an dem die Rechtskraft der Abweisung bekannt gemacht wurde. `vermoegenBescheinigt`: Der Antragsteller bescheinigt, dass nun Vermögen da ist. `vorschussBereit`: Er ist bereit, den Vorschuss zu erlegen. `imVerzeichnis`: Im Vermögensverzeichnis, das ein Gläubiger beantragt hat, kam Vermögen zum Vorschein.
    * @key p71b/abs1/satz3
    * @key p71b/abs2/satz2
    * @nicht-modelliert p71b/abs1/satz1: Hinweis im Spruch.
    * @nicht-modelliert p71b/abs1/satz2: Bekanntmachung.
    * @nicht-modelliert p71b/abs2/satz1: Vorlage des Vermögensverzeichnisses. -/
def neuerAntragGenuegt (rechtskraftBekannt neu : Datum) (vermoegenBescheinigt vorschussBereit imVerzeichnis : Bool) : Bool :=
  Datum.lt (rechtskraftBekannt.plusMonate 6) neu || vermoegenBescheinigt || vorschussBereit || imVerzeichnis

/-- Rechtskraft bekannt gemacht am 10. März 2027: Bis 10. September 2027 braucht der neue Antrag eine Grundlage. Bei Bekanntmachung am 12. März 2027 endet die Zeit am Sonntag, 12. September; der Antrag vom Montag ist frei (Zeitablauf, Gegenlesart im Kopf). -/
theorem io_neuer_antrag_nach_abweisung :
    let n := neuerAntragGenuegt ⟨2027, 3, 10⟩
    n ⟨2027, 9, 10⟩ false false false = false ∧ n ⟨2027, 9, 11⟩ false false false = true ∧ n ⟨2027, 4, 1⟩ true false false = true ∧ n ⟨2027, 4, 1⟩ false true false = true ∧ n ⟨2027, 4, 1⟩ false false true = true ∧
    neuerAntragGenuegt ⟨2027, 3, 12⟩ ⟨2027, 9, 12⟩ false false false = false ∧ neuerAntragGenuegt ⟨2027, 3, 12⟩ ⟨2027, 9, 13⟩ false false false = true := by
  decide

/-- Ergebnis eines Rekurses gegen die Abweisung mangels Vermögens. -/
inductive Rekursergebnis where
  /-- Bestätigt. -/
  | bestaetigt
  /-- Der Antrag wird aus einem anderen Grund abgewiesen, etwa weil der Schuldner zahlungsfähig ist. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 71b Abs 3: Ist die Eintragung in der Insolvenzdatei zu löschen?
    * @key p71b/abs3 -/
def eintragungLoeschen : Rekursergebnis → Ausgang
  | .andererGrund => .besteht
  | .bestaetigt => .nichtGeregelt

/-- Beide Ergebnisse. -/
theorem io_loeschung_insolvenzdatei : eintragungLoeschen .andererGrund = .besteht ∧ eintragungLoeschen .bestaetigt = .nichtGeregelt := by
  decide

/-! ## Rekurs (§ 71c) -/

/-- Wer Rekurs erheben will. -/
inductive Rekurswerber where
  /-- Der Schuldner, vertreten durch seine Organe. -/
  | schuldner
  /-- Ein Gläubiger mit bescheinigter Forderung; ob er schon voll bezahlt ist. -/
  | glaeubiger (bezahlt : Bool)
  /-- Gesellschafter einer GmbH; ob es Geschäftsführer oder Liquidatoren gibt. -/
  | gesellschafter (organVorhanden : Bool)
  /-- Bevorrechteter Gläubigerschutzverband. -/
  | schutzverband
  /-- Jemand anderer; ob seine Rechte berührt werden. -/
  | anderer (rechteBeruehrt : Wertung)
  deriving DecidableEq, Repr

/-- § 71c Abs 1: Kann diese Person den Beschluss über die Eröffnung oder die Abweisung anfechten? Für die Abweisung ist die Rechtsprechung zu Gläubigern und Gesellschaftern sinngemäß übertragen.
    * @key p71c/abs1 -/
def rekursberechtigt : Rekurswerber → Ausgang
  | .schuldner | .schutzverband => .besteht
  | .glaeubiger bezahlt => if bezahlt then .nichtGeregelt else .besteht
  | .gesellschafter organVorhanden => if organVorhanden then .nichtGeregelt else .besteht
  | .anderer r => folgeWenn r

/-- Alle Arten. -/
theorem io_rekurs_berechtigt :
    rekursberechtigt .schuldner = .besteht ∧ rekursberechtigt .schutzverband = .besteht ∧ rekursberechtigt (.glaeubiger false) = .besteht ∧ rekursberechtigt (.glaeubiger true) = .nichtGeregelt ∧ rekursberechtigt (.gesellschafter true) = .nichtGeregelt ∧ rekursberechtigt (.gesellschafter false) = .besteht ∧
    rekursberechtigt (.anderer .ja) = .besteht ∧ rekursberechtigt (.anderer .nein) = .nichtGeregelt := by
  decide

/-- § 71c Abs 2: Schiebt das Rechtsmittel die Wirkung auf? `eroeffnet`: Der Beschluss hat das Verfahren eröffnet; sonst hat er den Antrag abgewiesen.
    * @key p71c/abs2 -/
def aufschiebendeWirkung (eroeffnet : Bool) : Ausgang := if eroeffnet then .ausgeschlossen else .nichtGeregelt

/-- Das Verfahren läuft trotz Rekurs weiter. -/
theorem io_rekurs_aufschiebend : aufschiebendeWirkung true = .ausgeschlossen ∧ aufschiebendeWirkung false = .nichtGeregelt := by
  decide

/-! ## Den Vorschuss zurückholen (§ 71a Abs 3, § 71d) -/

/-- Von wem jemand den Vorschuss zurückverlangt. -/
inductive Schuldner71d where
  /-- Aus der Insolvenzmasse, als Masseforderung (§ 71a Abs 3). -/
  | masse
  /-- Von jemandem, der nach § 69 zum Antrag verpflichtet war; ob er ihn schuldhaft nicht gestellt hat. -/
  | antragspflichtig (schuldhaft : Wertung)
  /-- Vom Schuldner, der nicht antragspflichtig war, oder von anderen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 71a Abs 3 und § 71d Abs 1 Satz 1: Kann der Vorschuss von dort verlangt werden? Aus der Masse nur, wenn er rechtzeitig erlegt wurde.
    * @key p71a/abs3
    * @key p71d/abs1/satz1 -/
def rueckgriff (rechtzeitigErlegt : Bool) : Schuldner71d → Ausgang
  | .masse => if rechtzeitigErlegt then .besteht else .nichtGeregelt
  | .antragspflichtig s => folgeWenn s
  | .andere => .nichtGeregelt

/-- Masse, säumige Geschäftsführerin, Geschäftsführer ohne Verschulden, andere. -/
theorem io_vorschuss_rueckgriff :
    rueckgriff true .masse = .besteht ∧ rueckgriff false .masse = .nichtGeregelt ∧ rueckgriff true (.antragspflichtig .ja) = .besteht ∧ rueckgriff true (.antragspflichtig .nein) = .nichtGeregelt ∧ rueckgriff true .andere = .nichtGeregelt := by
  decide

/-- § 71d Abs 1 Satz 2: Ist der Anspruch an diesem Tag verjährt? `nachAbs2`: Er stützt sich auf Abs 2, für den die drei Jahre nicht ausdrücklich gelten. `karfreitag`: ob der Karfreitag das Fristende verschiebt.
    * @key p71d/abs1/satz2 -/
def verjaehrt (karfreitag : Wertung) (aufhebung tag : Datum) (nachAbs2 : Bool) : Wertung :=
  match inFrist (argKalender karfreitag) (aufhebung.plusMonate 36) tag with
  | .ja => .nein
  | .nein => if nachAbs2 then .offen else .ja
  | .offen => .offen

/-- Aufhebung am 10. Mai 2027: Der letzte Tag ist Freitag, 10. Mai 2030. Fällt das Ende auf den Karfreitag (19. April 2030), ist der Dienstag nach Ostern `offen`. -/
theorem io_rueckgriff_verjaehrung :
    verjaehrt .offen ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ false = .nein ∧ verjaehrt .offen ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ false = .ja ∧ verjaehrt .offen ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ true = .offen ∧ verjaehrt .offen ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ true = .nein ∧ verjaehrt .offen ⟨2027, 4, 19⟩ ⟨2030, 4, 23⟩ false = .offen := by
  decide +kernel

/-- Wer nach §§ 72a, 72d zum Vorschuss verpflichtet gewesen wäre. -/
inductive Vorschusspflichtiger where
  /-- Organ einer juristischen Person, jetzt oder in den letzten drei Monaten vor dem Antrag. -/
  | organ
  /-- Notgeschäftsführer. -/
  | notgeschaeftsfuehrer
  /-- Gesellschafter mit diesem Anteil in Promille. -/
  | gesellschafter (promille : Nat)
  /-- Unbeschränkt haftender Gesellschafter einer Personengesellschaft. -/
  | haftenderPersonengesellschafter
  deriving DecidableEq, Repr

/-- § 71d Abs 2 mit § 72a und § 72d: Betrag in Cent, der ohne Verschulden verlangt werden kann; 0 heißt: auf diesem Weg nichts. Für Anträge seit 1. Juli 2010.
    * @key p71d/abs2/satz1
    * @nicht-modelliert p71d/abs2/satz2: Entscheidung durch Beschluss des Insolvenzgerichts.
    * @nicht-modelliert p71d/abs2/satz3: Rechtsmittel und Vollstreckung wie nach § 72b. -/
def rueckgriffOhneVerschulden (antrag : Datum) (vorschuss : Nat) (v : Vorschusspflichtiger) : Nat :=
  if Datum.le antrag ⟨2010, 6, 30⟩ then 0
  else match v with
    | .organ => min vorschuss 400000
    | .gesellschafter p => if 500 < p then min vorschuss 400000 else 0
    | .notgeschaeftsfuehrer | .haftenderPersonengesellschafter => 0

/-- Vorschuss 5.000 Euro: vom Geschäftsführer 4.000 Euro, von der Gesellschafterin mit genau der Hälfte nichts. -/
theorem io_rueckgriff_ohne_verschulden :
    let r := rueckgriffOhneVerschulden ⟨2026, 11, 2⟩
    r 500000 .organ = 400000 ∧ r 300000 .organ = 300000 ∧ r 500000 (.gesellschafter 501) = 400000 ∧ r 300000 (.gesellschafter 501) = 300000 ∧ r 500000 (.gesellschafter 500) = 0 ∧ r 500000 .notgeschaeftsfuehrer = 0 ∧ r 500000 .haftenderPersonengesellschafter = 0 ∧
    rueckgriffOhneVerschulden ⟨2010, 7, 1⟩ 500000 .organ = 400000 ∧ rueckgriffOhneVerschulden ⟨2010, 6, 30⟩ 500000 .organ = 0 := by
  decide

end AustrianLawLean.IO.Kostendeckung
