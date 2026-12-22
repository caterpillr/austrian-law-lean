import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WEG.Begruendung

/-!
# Regelungsgegenstand, Mietverhältnis und Beilagen zur Einverleibung (§§ 1, 4, 6 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 1 (`NOR40029885`), § 4 (`NOR40029888`), § 6 (`NOR40080360`).

Zitate:
* **§ 1 WEG 2002:**
  * § 1: „Dieses Bundesgesetz regelt die Rechtsform des Wohnungseigentums, insbesondere die Voraussetzungen, die Begründung, den Erwerb und das Erlöschen von Wohnungseigentum, die Rechte und Pflichten der Wohnungseigentümer und Wohnungseigentumsbewerber, des Wohnungseigentumsorganisators und des Verwalters, die Verwaltung der Liegenschaft, die Eigentümergemeinschaft, die Ausschließung von Wohnungseigentümern, das vorläufige Wohnungseigentum des Alleineigentümers der Liegenschaft und das wohnungseigentumsrechtliche Außerstreitverfahren.“
* **§ 4 WEG 2002:**
  * § 4 Abs 1: „Mit der Begründung von Wohnungseigentum an einem vermieteten wohnungseigentumstauglichen Objekt geht die Rechtsstellung des Vermieters auf den Wohnungseigentümer über, dem das Wohnungseigentum an diesem Objekt zukommt.“
  * § 4 Abs 2: „Soweit der Hauptmieter des Wohnungseigentumsobjekts Geldansprüche aus dem Mietverhältnis, die noch aus der Zeit vor der Begründung des Wohnungseigentums an dem von ihm gemieteten Objekt herrühren, gegen den Wohnungseigentümer auch durch Exekution nicht hereinbringen kann, haftet die Eigentümergemeinschaft für den Ausfall.“
  * § 4 Abs 3: „Der Hauptmieter des Wohnungseigentumsobjekts kann mietrechtliche Ansprüche, die sich auf die allgemeinen Teile der Liegenschaft oder auf die Liegenschaft als Gesamtheit beziehen, ungeachtet der Rechtsstellung des Wohnungseigentümers als Vermieter auch gegen die Eigentümergemeinschaft geltend machen.“
* **§ 6 WEG 2002:**
  * § 6 Abs 1 Satz 1: „Dem Antrag auf Einverleibung sind jedenfalls beizulegen“
  * § 6 Abs 1 Z 1: „die schriftliche Vereinbarung der Miteigentümer nach § 3 Abs. 1 Z 1 oder die gerichtliche Entscheidung nach § 3 Abs. 1 Z 2 bis 4,“
  * § 6 Abs 1 Z 2: „die Bescheinigung der Baubehörde oder das Gutachten eines für den Hochbau zuständigen Ziviltechnikers oder eines allgemein beeideten und gerichtlich zertifizierten Sachverständigen für das Hochbau- oder das Immobilienwesen über den Bestand an wohnungseigentumstauglichen Objekten,“
  * § 6 Abs 1 Z 3: „das Nutzwertgutachten (§ 9 Abs. 1) oder die rechtskräftige Entscheidung über die gerichtliche Nutzwertfestsetzung (§ 9 Abs. 2).“
  * § 6 Abs 2: „Die Bescheinigung oder das Gutachten gemäß Abs. 1 Z 2 darf schon auf Grund der behördlich bewilligten Baupläne auf Antrag eines Miteigentümers oder eines Wohnungseigentumsbewerbers ausgestellt werden; der Verfasser eines solches Gutachtens hat der zuständigen Baubehörde eine Ausfertigung des Gutachtens zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 1 (1 Treffer), § 4 (7), § 6 (3). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* RS0121465 (§ 4 Abs 3): »§ 4 Abs 3 WEG 2002 führt zu einer solidarischen Haftung in der Hauptsache.« Die Haftung zwischen den Gegnern ist nicht Gegenstand; das Modell sagt nur, gegen wen sich ein Anspruch richten kann.
* RS0123507 (§ 4 Abs 3): »Ansprüche des Mieters im Zusammenhang mit der Abrechnung iSd §§ 20 Abs 3, 21 Abs 3 MRG sind« auf die Liegenschaft als Gesamtheit bezogene Ansprüche (Bezug ‚Betriebskostenabrechnung‘ in `MietverhaeltnisEinverleibung.gegenEigentuemergemeinschaft`).
* RS0124154 (§ 4 Abs 1): »für die Geltendmachung sämtlicher aus dem Mietverhältnis resultierender Ansprüche (vorbehaltlich der Sonderregelungen der Abs 2 und 3 leg cit) ausschließlich der einzelne Wohnungseigentümer als neuer Vertragspartner aktiv- und passivlegitimiert ist.«
* RS0125753 (§ 4 Abs 1): »Zwar kommt der Eigentümergemeinschaft iSd § 4 Abs 1 WEG auch im Altmietverhältnis keine Vermieterposition zu«. Daher hat der Ergebnistyp keinen Ausgang ‚Eigentümergemeinschaft als Vermieterin‘.
* RS0118852 (§ 6): »die rechtliche Beurteilung der Begründbarkeit von Wohnungseigentum hat das Gericht selbständig zu prüfen.« (`MietverhaeltnisEinverleibung.pruefeAntrag`).
* RS0118481 (§ 6): »Wohnungseigentum kann an einer Liegenschaft bereits vor Errichtung der Gebäude nur auf Grund der behördlich genehmigten Baupläne begründet werden.« (§ 6 Abs 2, Ausstellung auf Planbasis).

Nicht übernommen:
* RS0118848 (§ 2 Abs 2, Aufzählung der wohnungseigentumstauglichen Objekte): betrifft § 2, nicht § 1.
* RS0021201 (Eintritt in vor der Begründung geschlossene Mietverträge, Erhaltungsarbeiten; altes Recht): keine eigene Rechenregel zu § 4.
* RS0120286 (§ 56 Abs 5 WEG 2002, Übergang anhängiger MRG-Verfahren): Übergangsrecht außerhalb dieses Pakets.
* RS0124153 (Beschränkung des eingetragenen Bestandrechts auf Objekte): Grundbuchsfolge, die § 4 nicht anordnet.
* RS0120726 (Zahl der Kfz-Abstellplätze nach § 5 Abs 2): betrifft § 5.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 4 Abs 2: ‚auch durch Exekution nicht hereinbringen kann‘ setzt eine Feststellung voraus; solange sie fehlt, ist die Haftung offen.
* § 4 Abs 3: zum Anspruch, der nur das Objekt betrifft, schweigt Abs 3; die Verneinung für die Eigentümergemeinschaft folgt erst aus RS0124154.

## Befunde

* **Der Vermieter wechselt, nicht die Gemeinschaft (`vermieter_uebergang`):** Mit der Begründung geht die Rechtsstellung auf den Wohnungseigentümer des Objekts über, nur wenn das Objekt vermietet, tauglich und Wohnungseigentum begründet ist.
* **Ausfallhaftung ist Teilbetrag (`ausfallhaftung_nie_mehr_als_anspruch`):** Die Gemeinschaft haftet ‚soweit‘, also nur für das Uneinbringliche.
* **Beilagen genügen nicht (`beilagen_ersetzen_keine_pruefung`):** Vollständige Beilagen ersetzen die Prüfung des Gerichts nicht.

**Annahmen:** ‚Aus der Zeit vor der Begründung‘ heißt Entstehung vor dem Tag der Begründung. Die Beilagen sind als vorliegend oder fehlend erfasst; ihre inhaltliche Richtigkeit prüft das Modell nicht.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 45 Mutanten, 40 gültig, 40 getötet, 0 überlebt, 5 ungültig; kein Satz ohne brechenden Mutanten.

## Nicht modelliert

* @nicht-modelliert p1/t1: reine Gegenstandsbeschreibung mit ‚insbesondere‘, ohne Voraussetzung, Rechtsfolge, Zahl oder Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4, 6 WEG 2002, OGH RS0124154, RS0125753, RS0123507, RS0118852 | `vermieter_uebergang`, `ausfallhaftung_nie_mehr_als_anspruch`, `gegen_eg_beispiele`, `beilagen_ersetzen_keine_pruefung`, `planbasis_beispiele`

namespace AustrianLawLean.WEG.MietverhaeltnisEinverleibung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 4: Mietverhältnis -/

/-- Wer nach Begründung von Wohnungseigentum Vermieter ist. -/
inductive Vermieter where
  /-- Der Wohnungseigentümer, dem das Wohnungseigentum am Objekt zukommt. -/
  | wohnungseigentuemer
  /-- Zu diesem Fall sagt § 4 Abs 1 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Eigentümergemeinschaft kommt als Vermieterin nicht vor (RS0125753: auch im Altmietverhältnis keine Vermieterposition).
    Die Voraussetzungen des Textes sind Eingaben: das Objekt ist vermietet und wohnungseigentumstauglich, das Wohnungseigentum
    an ihm ist begründet und kommt jemandem zu. Fehlt eine, sagt Abs 1 nichts.

    @key p4/abs1 -/
def vermieterNachBegruendung (vermietet tauglich begruendet : Bool) : Vermieter :=
  if vermietet && tauglich && begruendet then .wohnungseigentuemer else .nichtGeregelt

/-- Liegen alle drei Voraussetzungen vor, geht die Rechtsstellung des Vermieters auf den Wohnungseigentümer über; ohne eine
    davon ist nichts geregelt. -/
theorem vermieter_uebergang (v t b : Bool) :
    vermieterNachBegruendung v t b = .wohnungseigentuemer ↔ v = true ∧ t = true ∧ b = true := by
  cases v <;> cases t <;> cases b <;> decide

/-- Der Anspruch eines Hauptmieters, für dessen Ausfall die Eigentümergemeinschaft haften soll. -/
structure Mietforderung where
  /-- Der Anspruch ist ein Geldanspruch. -/
  geldanspruch : Bool
  /-- Der Anspruch rührt aus dem Mietverhältnis her. -/
  ausMietverhaeltnis : Bool
  /-- Tag, aus dem er herrührt. -/
  entstanden : Datum
  /-- Tag der Begründung des Wohnungseigentums an dem gemieteten Objekt. -/
  begruendung : Datum
  /-- Höhe in Cent. -/
  betrag : Nat
  /-- Was auch durch Exekution gegen den Wohnungseigentümer nicht hereinzubringen ist, in Cent; `none`, solange das nicht
      feststeht. -/
  uneinbringlich : Option Nat
  deriving DecidableEq, Repr

/-- Die Haftung der Eigentümergemeinschaft für den Ausfall. -/
inductive Ausfallhaftung where
  /-- Haftung in dieser Höhe (Cent). -/
  | haftet (betrag : Nat)
  /-- Ob und wie viel nicht hereinzubringen ist, steht nicht fest. -/
  | offen
  /-- Ein Anspruch, den § 4 Abs 2 nicht nennt (kein Geldanspruch, nicht aus dem Mietverhältnis, nicht aus der Zeit davor). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 4 Abs 2: „Soweit“ der Geldanspruch aus der Zeit vor der Begründung auch durch Exekution nicht hereinzubringen ist, haftet die
    Eigentümergemeinschaft; der Betrag der Haftung ist der uneinbringliche Teil, höchstens der Anspruch selbst. Der Tag der
    Begründung zählt nicht zur Zeit davor.

    @key p4/abs2 -/
def ausfallhaftungEG (f : Mietforderung) : Ausfallhaftung :=
  if f.geldanspruch && f.ausMietverhaeltnis && Datum.lt f.entstanden f.begruendung then
    match f.uneinbringlich with
    | some u => .haftet (min u f.betrag)
    | none => .offen
  else .nichtGeregelt

/-- Musterfall: 1 000 Euro Forderung von 2025, Begründung am 1. März 2026, 400 Euro uneinbringlich. -/
def musterForderung : Mietforderung :=
  { geldanspruch := true, ausMietverhaeltnis := true, entstanden := ⟨2025, 6, 1⟩, begruendung := ⟨2026, 3, 1⟩,
    betrag := 100000, uneinbringlich := some 40000 }

/-- Ausfall statt Ganzes: Die Haftung ist nur der uneinbringliche Teil; alles uneinbringliche, aber nie mehr als der Anspruch; am Tag der
    Begründung ist der Anspruch nicht mehr aus der Zeit davor; ohne Feststellung der Uneinbringlichkeit offen. -/
theorem ausfallhaftung_beispiele :
    ausfallhaftungEG musterForderung = .haftet 40000 ∧
    ausfallhaftungEG { musterForderung with uneinbringlich := some 250000 } = .haftet 100000 ∧
    ausfallhaftungEG { musterForderung with entstanden := ⟨2026, 2, 28⟩ } = .haftet 40000 ∧
    ausfallhaftungEG { musterForderung with entstanden := ⟨2026, 3, 1⟩ } = .nichtGeregelt ∧
    ausfallhaftungEG { musterForderung with geldanspruch := false } = .nichtGeregelt ∧
    ausfallhaftungEG { musterForderung with ausMietverhaeltnis := false } = .nichtGeregelt ∧
    ausfallhaftungEG { musterForderung with uneinbringlich := none } = .offen := by decide

/-- Die Haftung übersteigt den Anspruch nie, wie groß der Ausfall auch ist. -/
theorem ausfallhaftung_nie_mehr_als_anspruch (f : Mietforderung) (n : Nat) (h : ausfallhaftungEG f = .haftet n) :
    n ≤ f.betrag := by
  unfold ausfallhaftungEG at h
  split at h
  · cases hu : f.uneinbringlich with
    | none => simp [hu] at h
    | some u =>
      simp [hu] at h
      omega
  · cases h

/-- Worauf sich ein mietrechtlicher Anspruch des Hauptmieters bezieht. -/
inductive Anspruchsbezug where
  /-- Nur auf das gemietete Objekt. -/
  | objekt
  /-- Auf die allgemeinen Teile der Liegenschaft. -/
  | allgemeineTeile
  /-- Auf die Liegenschaft als Gesamtheit. -/
  | liegenschaftGesamt
  /-- Aus der Abrechnung nach §§ 20 Abs 3, 21 Abs 3 MRG (RS0123507: auf die Liegenschaft als Gesamtheit bezogen). -/
  | betriebskostenabrechnungMRG
  deriving DecidableEq, Repr

/-- Kann der Hauptmieter gegen diesen Gegner vorgehen? -/
inductive Passivlegitimation where
  | ja
  | nein
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Ansprüche, die sich auf die allgemeinen Teile oder auf die Liegenschaft als Gesamtheit beziehen, können „auch“ gegen die
    Eigentümergemeinschaft geltend gemacht werden. Für die übrigen ist nach RS0124154 ausschließlich der Wohnungseigentümer
    passivlegitimiert.

    @key p4/abs3 -/
def gegenEigentuemergemeinschaft : Anspruchsbezug → Passivlegitimation
  | .objekt => .nein
  | .allgemeineTeile => .ja
  | .liegenschaftGesamt => .ja
  | .betriebskostenabrechnungMRG => .ja

/-- Die vier Bezüge: Nur beim Objekt bleibt die Eigentümergemeinschaft außen vor; die Abrechnung nach MRG zählt wie die Liegenschaft
    als Gesamtheit. -/
theorem gegen_eg_beispiele :
    gegenEigentuemergemeinschaft .objekt = .nein ∧ gegenEigentuemergemeinschaft .allgemeineTeile = .ja ∧
    gegenEigentuemergemeinschaft .liegenschaftGesamt = .ja ∧
    gegenEigentuemergemeinschaft .betriebskostenabrechnungMRG = gegenEigentuemergemeinschaft .liegenschaftGesamt := by decide

/-! ## § 6: Beilagen des Antrags auf Einverleibung -/

/-- Wer das Gutachten nach § 6 Abs 1 Z 2 ausgestellt hat. -/
inductive Aussteller where
  /-- Bescheinigung der Baubehörde. -/
  | baubehoerde
  /-- Für den Hochbau zuständiger Ziviltechniker. -/
  | ziviltechnikerHochbau
  /-- Allgemein beeideter und gerichtlich zertifizierter Sachverständiger für das Hochbau- oder das Immobilienwesen. -/
  | sachverstaendiger
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- Ob das Gutachten oder die Bescheinigung von einer der im Gesetz genannten Stellen stammt. -/
def Aussteller.genannt : Aussteller → Bool
  | .baubehoerde | .ziviltechnikerHochbau | .sachverstaendiger => true
  | .andere => false

/-- Die Beilagen, die fehlen können. -/
inductive Beilage where
  /-- Z 1: schriftliche Vereinbarung nach § 3 Abs 1 Z 1 oder gerichtliche Entscheidung nach Z 2 bis 4. -/
  | titel
  /-- Z 2: Bescheinigung der Baubehörde oder Gutachten über den Bestand an wohnungseigentumstauglichen Objekten. -/
  | bestandsnachweis
  /-- Z 3: Nutzwertgutachten oder rechtskräftige Entscheidung über die gerichtliche Nutzwertfestsetzung. -/
  | nutzwert
  deriving DecidableEq, Repr

/-- Was der Antrag beigelegt hat. -/
structure Antrag6 where
  /-- Das Vorhaben nach § 3 (`WEG.Begruendung.Vorhaben`); das Gericht prüft die Begründbarkeit selbst (RS0118852). -/
  vorhaben : Begruendung.Vorhaben
  /-- Schriftliche Vereinbarung der Miteigentümer liegt bei. -/
  vereinbarungBeigelegt : Bool
  /-- Gerichtliche Entscheidung liegt bei. -/
  entscheidungBeigelegt : Bool
  /-- Bescheinigung oder Gutachten über den Bestand, mit Aussteller; `none`, wenn keines beiliegt. -/
  bestandsnachweis : Option Aussteller
  /-- Nutzwertgutachten liegt bei. -/
  nutzwertgutachten : Bool
  /-- Rechtskräftige Entscheidung über die gerichtliche Nutzwertfestsetzung liegt bei. -/
  nutzwertentscheidung : Bool

/-- § 6 Abs 1: Welche Beilage fehlt. Die Vereinbarung nach § 3 Abs 1 Z 1 genügt nur, wenn der Titel der Wohnungseigentumsvertrag ist, sonst
    die gerichtliche Entscheidung. Die Liste ist „jedenfalls“ beizulegen: Vollständigkeit heißt nicht, dass nicht mehr verlangt werden kann.

    @key p6/abs1/satz1
    @key p6/abs1/z1
    @key p6/abs1/z2
    @key p6/abs1/z3 -/
def fehlendeBeilagen (a : Antrag6) : List Beilage :=
  (if (match a.vorhaben.titel with
      | .wohnungseigentumsvertrag => a.vereinbarungBeigelegt
      | _ => a.entscheidungBeigelegt) then [] else [.titel]) ++
  (if (match a.bestandsnachweis with
      | some x => x.genannt
      | none => false) then [] else [.bestandsnachweis]) ++
  (if a.nutzwertgutachten || a.nutzwertentscheidung then [] else [.nutzwert])

/-- Ergebnis der Prüfung des Antrags, soweit dieses Modul sie abbildet. -/
inductive Einverleibungspruefung where
  /-- Eine Beilage nach § 6 Abs 1 fehlt. -/
  | beilagenFehlen (fehlend : List Beilage)
  /-- Die Beilagen sind da, das Gericht verneint aber die Begründbarkeit (§ 3). -/
  | nichtBegruendbar
  /-- Kein Hindernis, das dieses Modell kennt. -/
  | keinHindernis
  deriving DecidableEq, Repr

/-- § 6 Abs 1 mit RS0118852: Die Beilagen ersetzen die eigene Prüfung des Gerichts nicht; `WEG.Begruendung.zulaessig` bleibt. -/
def pruefeAntrag (a : Antrag6) : Einverleibungspruefung :=
  if fehlendeBeilagen a ≠ [] then .beilagenFehlen (fehlendeBeilagen a)
  else if Begruendung.zulaessig a.vorhaben then .keinHindernis
  else .nichtBegruendbar

/-- Liegen alle Beilagen bei und ist das Vorhaben nach § 3 unzulässig, bleibt der Antrag erfolglos (RS0118852). -/
theorem beilagen_ersetzen_keine_pruefung (a : Antrag6) (h : fehlendeBeilagen a = [])
    (hz : Begruendung.zulaessig a.vorhaben = false) : pruefeAntrag a = .nichtBegruendbar := by
  simp [pruefeAntrag, h, hz]

/-- Ein vollständiger Antrag auf Grund des Vertrags. -/
def musterAntrag : Antrag6 :=
  { vorhaben := { titel := .wohnungseigentumsvertrag, alleMiteigentuemer := true, schriftlich := true, alleObjekte := true, anAllgemeinenTeilen := false },
    vereinbarungBeigelegt := true, entscheidungBeigelegt := false, bestandsnachweis := some .ziviltechnikerHochbau,
    nutzwertgutachten := true, nutzwertentscheidung := false }

/-- Vollständig; jede Beilage einzeln fehlend; bei einem gerichtlichen Titel genügt die Vereinbarung nicht; jeder genannte Aussteller zählt, ein anderer nicht; das
    Nutzwertgutachten oder die Entscheidung genügen. -/
theorem beilagen_beispiele :
    pruefeAntrag musterAntrag = .keinHindernis ∧
    fehlendeBeilagen { musterAntrag with vereinbarungBeigelegt := false } = [.titel] ∧
    fehlendeBeilagen { musterAntrag with vorhaben := { musterAntrag.vorhaben with titel := .klageNachP43 } } = [.titel] ∧
    fehlendeBeilagen { musterAntrag with
      vorhaben := { musterAntrag.vorhaben with titel := .aufteilungEhegut }, entscheidungBeigelegt := true } = [] ∧
    fehlendeBeilagen { musterAntrag with bestandsnachweis := none } = [.bestandsnachweis] ∧
    fehlendeBeilagen { musterAntrag with bestandsnachweis := some .andere } = [.bestandsnachweis] ∧
    fehlendeBeilagen { musterAntrag with bestandsnachweis := some .baubehoerde } = [] ∧
    fehlendeBeilagen { musterAntrag with bestandsnachweis := some .sachverstaendiger } = [] ∧
    fehlendeBeilagen { musterAntrag with nutzwertgutachten := false } = [.nutzwert] ∧
    fehlendeBeilagen { musterAntrag with nutzwertgutachten := false, nutzwertentscheidung := true } = [] := by
  decide

/-- Wer auf Grund bewilligter Baupläne die Ausstellung beantragt. -/
inductive Antragsteller6 where
  | miteigentuemer
  | wohnungseigentumsbewerber
  | andere
  deriving DecidableEq, Repr

/-- Ob § 6 Abs 2 die Ausstellung schon auf Grund der Pläne deckt. -/
inductive Planausstellung where
  /-- Die Bescheinigung oder das Gutachten darf schon auf Grund der behördlich bewilligten Baupläne ausgestellt werden. -/
  | gedeckt
  /-- Dazu sagt Abs 2 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6 Abs 2 erster Halbsatz (RS0118481: Wohnungseigentum kann vor Errichtung der Gebäude auf Grund der genehmigten Pläne begründet werden).

    @key p6/abs2 -/
def darfAufPlanbasis (antragsteller : Antragsteller6) (planBewilligt : Bool) : Planausstellung :=
  match antragsteller with
  | .andere => .nichtGeregelt
  | _ => if planBewilligt then .gedeckt else .nichtGeregelt

/-- § 6 Abs 2 zweiter Halbsatz: Der Verfasser „eines solches Gutachtens“ (also eines auf Planbasis) hat der Baubehörde eine Ausfertigung zu
    übermitteln; die Bescheinigung der Baubehörde ist kein Gutachten. `some true`: die Pflicht trifft; `none`: dieser Satz ordnet sie nicht an. -/
def mussAusfertigungUebermitteln (aufPlanbasis : Bool) (aussteller : Aussteller) : Option Bool :=
  if aufPlanbasis && (aussteller == .ziviltechnikerHochbau || aussteller == .sachverstaendiger) then some true else none

/-- Plan bewilligt und Antrag eines Miteigentümers oder Bewerbers: gedeckt; sonst nicht geregelt. Übermittlungspflicht trifft die Verfasser der Gutachten. -/
theorem planbasis_beispiele :
    darfAufPlanbasis .miteigentuemer true = .gedeckt ∧ darfAufPlanbasis .wohnungseigentumsbewerber true = .gedeckt ∧
    darfAufPlanbasis .andere true = .nichtGeregelt ∧ darfAufPlanbasis .miteigentuemer false = .nichtGeregelt ∧
    mussAusfertigungUebermitteln true .ziviltechnikerHochbau = some true ∧
    mussAusfertigungUebermitteln true .sachverstaendiger = some true ∧
    mussAusfertigungUebermitteln true .baubehoerde = none ∧ mussAusfertigungUebermitteln true .andere = none ∧
    mussAusfertigungUebermitteln false .sachverstaendiger = none := by decide

end AustrianLawLean.WEG.MietverhaeltnisEinverleibung
