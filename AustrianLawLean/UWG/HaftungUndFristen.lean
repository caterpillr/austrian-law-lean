import AustrianLawLean.UWG.Ansprueche
import AustrianLawLean.ABGB.SchadenMehrere
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.MarkSchG.Verletzung
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Unlauterer Wettbewerb: Wer haftet, wie lange und wer Auskunft bekommt (§§ 13, 14a, 17, 18, 20 UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 13 (`NOR40245452`), § 14a (`NOR40245454`), § 17 (`NOR12033590`), § 18 (`NOR40245456`), § 20 (`NOR12033593`).

Dazu gerechnet: § 7a Abs 1 und 4 (`NOR40279753`), § 9 Abs 3 bis 5 (`NOR40245451`). § 9 verweist auf § 150 PatG (`NOR40059500`), § 151 PatG (`NOR12028805`), § 152 PatG (`NOR40059502`) und § 58 MSchG (`MarkSchG.Schutz`). Die übrigen Absätze der §§ 7a und 9 rechnet `UWG.Ansprueche`.

* **Der Betrieb haftet für seine Leute:** Unlautere Werbung eines Mitarbeiters muss das Unternehmen abstellen, auch wenn die Leitung nichts davon wusste. Nach § 18 schuldet es Schadenersatz nur, wenn sie davon wusste oder wissen musste. Andere Gesetze, etwa §§ 1313a und 1315 ABGB, können weiter gehen.
* **Frist:** Wer Verstoß und Verletzer kennt, hat sechs Monate für die Klage auf Unterlassung, längstens drei Jahre. Solange der Verstoß dauert, läuft keine Frist.
* **Auskunft:** Arbeiterkammer, VKI und ähnliche Stellen erfahren vom Telefon- oder Postanbieter, wer hinter einer geheimen Nummer oder einem Postfach steht.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm: § 13 1, § 18 73, § 20 17, §§ 7a, 14a und 17 0 (Justiz), alle gelesen; VwGH und VfGH: je 0. § 9 hat 655 Treffer (Justiz); gelesen sind nur die Rechtssätze zu den hier gerechneten Absätzen, die auch bei §§ 18, 20 oder 24 stehen.

* **OGH RS0079818** (`ECLI:AT:OGH0002:1956:RS0079818`): »Die Haftung des Unternehmers nach § 18 UWG ist eine Erfolgshaftung und setzt kein eigenes Verschulden der Organe der beklagten Gesellschaft voraus.«
* **OGH RS0079839:** »Der Unternehmer haftet jedenfalls für seinen Arbeitnehmer, auch wenn dieser zu einer derartigen Tätigkeit, in deren Verlauf sich der Wettbewerbsverstoß ereignet, an sich nicht befugt ist. Es genügt dass diese Tätigkeit im geschäftlichen Interesse des Inhabers des Unternehmens entfaltet wird.«
* **OGH RS0079628** (für andere als Arbeitnehmer): Die Haftung setzt voraus, dass der Inhaber »die Möglichkeit hat, sich von der Haftung zu befreien, indem er kraft seiner Beziehung zum Dritten für die Abstellung der Wettbewerbsverstöße dieses Dritten sorgt.«
* **OGH RS0079809:** Diese rechtliche Möglichkeit muss sich »aus dem Wesen des Rechtsverhältnisses zum Dritten« ergeben. Der Unternehmer muss seine Verträge nicht so gestalten, dass er Einfluss bekommt.
* **OGH RS0115631:** Die Handlung muss »in den gewerblichen Tätigkeitsbereich des Unternehmensinhabers« fallen.
* **OGH RS0079924:** Dass der Verstoß dem Unternehmen nützt, »reicht für sich allein in der Regel zur Begründung einer Haftung nach § 18 UWG nicht aus.«
* **OGH RS0143750** (4 Ob 76/25t vom 26. März 2026): Volltext gelesen. Eine Muttergesellschaft haftet nicht schon wegen der Beteiligung und auch nicht, weil sie Marken und Domains zur Verfügung stellt; es ist auch zu fragen, ob im Betrieb ihres eigenen Unternehmens gehandelt wurde.
* **OGH RS0143752** (4 Ob 76/25t): Inhaber ist, wer »das Unternehmen kraft eigenen Rechts und im eigenen Namen betreibt.«
* **OGH RS0079752:** »Bei einer juristischen Person bleibt die Haftung nach § 18 UWG auf diese selbst beschränkt und kann nicht auf ihre Organe ausgedehnt werden.«
* **OGH RS0079491:** Organe haften für eigene Beteiligung und auch, »wenn ihnen der Wettbewerbsverstoß bekannt geworden ist und sie diesen nicht verhindert haben, obwohl sie dazu infolge ihrer Organstellung in der Lage gewesen wären.«
* **OGH RS0112076:** Ein persönlich haftender Gesellschafter haftet jedenfalls dann nicht, »wenn er am Wettbewerbsverstoß nicht beteiligt war und schon kraft Gesetzes gar keine Möglichkeit hatte, den Wettbewerbsverstoß zu unterbinden.« Die frühere Rechtsprechung (RS0079591) hat er insoweit aufgegeben.
* **OGH RS0079591:** Mehrere Unterlassungspflichtige haften »nicht zur ungeteilten Hand«. § 17 gilt nur für den Schaden.
* **OGH RS0079953** (zu § 20 Abs 2): »Die Verjährung einer Unterlassungsanspruches nach dem UWG beginnt erst, wenn der das Gesetz verletzende Zustand aufhört.«
* **OGH RS0079954** (zur Regel, die früher Abs 3 war): Das gilt »sowohl für die dreijährige (objektive) Anspruchsverjährung als auch für die sechsmonatige (subjektive) Verjährung«.
* **OGH RS0130385:** Ein Dauerzustand verlangt, »dass der Verletzer die Möglichkeit hat, den lauterkeitswidrigen Zustand abzustellen.« Entscheidung dazu 4 Ob 85/15a (Volltext gelesen): Eine Zeitungsannonce ist »eine klassische Einzelhandlung mit Fortwirkungen«, dieselbe Annonce auf der eigenen Website »ein typischer Dauerzustand«. Kann der Werbende sie auf einer fremden Website nicht ändern oder löschen, ist auch sie eine Einzelhandlung.
* **OGH RS0079945:** Als bekannt gilt der Verletzer schon, wenn man ihn »in zumutbarer Weise ohne besondere Mühe« feststellen kann. Das Modell nimmt den Tag der Kenntnis als Angabe.
* **OGH RS0104576:** Was erst mehr als sechs Monate nach Kenntnis zusätzlich eingeklagt wird, »ist […] bereits verjährt.«
* **OGH RS0079947:** Die kurze Frist »gilt bloß für Unterlassungsansprüche aber nicht für Schadenersatzansprüche.«
* **OGH RS0014254:** »Ablehnung der Verwirkungslehre auch im Wettbewerbsrecht.«

**Materialien** (Auslegungshilfe): ErläutRV 528 BlgNR XXVIII. GP zu § 7a: Auf Unterlassung klagen können die ‚aktivlegitimierten juristischen Personen im Sinne des § 14 Abs. 1‘.

## Befunde

* **Der Betrieb, nicht nur der Mitarbeiter** (`uwg_inhaber_haftet`): Unterlassen muss der Inhaber auch, was er nicht wusste.
* **Nicht jeder Verstoß steht in § 18** (`uwg_inhaber_liste`): Verrät ein Mitarbeiter ein Geheimnis seines Arbeitgebers oder lässt er sich bestechen, haftet sein Betrieb dafür nicht nach § 18. Auch die neuen Regeln über Geschäftsgeheimnisse (§§ 26a ff) nennt § 18 nicht.
* **Sechs Monate sind kurz** (`uwg_sechs_monate`), beginnen aber erst, wenn die Werbung verschwindet (`uwg_solange_es_dauert`).
* **Der Abgemahnte steht nicht in der Liste** (`uwg_gegen_abmahner`): § 7a Abs 4 nennt Kammern, Behörde und Verbände, nicht den Betroffenen und nicht seine Mitbewerber.
* **Ohne Schuld ein Entgelt** (`uwg_entgelt_ohne_schuld`): Wer einen fremden Namen benützt, zahlt auch dann, wenn er nichts dafür kann.

## Auslegung

* **„im Betrieb“** (§ 18): Bei Arbeitnehmern genügt der geschäftliche Bezug, bei anderen muss der Inhaber das Verhalten verhindern können. Hat er nur den Anschein erweckt, der Täter gehöre zu ihm, genügt das nicht (OGH RS0120643); auf den Anschein stellte früher RS0079604 ab.
* **Drei Jahre bei einem Zustand** (§ 20): Die Frist läuft ab dem Ende des Zustands. Ist strittig, ob der Verletzer ihn abstellen konnte, ist die Antwort nur dann bestimmt, wenn beide Beginne dasselbe ergeben.
* **§ 13:** Er nennt das Verschulden nicht. Für Schadenersatz gilt die allgemeine Regel des § 1295 ABGB.
* **§ 9 Abs 5 „sinngemäß“:** § 58 MSchG betrifft jüngere registrierte Marken. Ob auch die Duldung eines nicht registrierten jüngeren Zeichens schadet, ist `offen`.
* **§ 9 Abs 4** nennt § 150 Abs 3 und 4 PatG (doppeltes Entgelt, immaterieller Schaden) nicht. Das Modell antwortet beim doppelten Entgelt `nichtGeregelt`.
* **Missbrauch durch Mitarbeiter** (§ 9 Abs 4 mit § 152 Abs 2 PatG): Das Entgelt schuldet nur der Inhaber. Wusste er nichts und hatte er nichts davon, sagt der Text nicht ausdrücklich, ob stattdessen der Mitarbeiter zahlt: `offen`. Der Aufbau spricht dafür: § 152 Abs 2 nimmt die Pflicht nur zugunsten des Mitarbeiters weg, und greift die Ausnahme, gilt wieder § 150 Abs 1 PatG für den Verletzer selbst.
* **§ 152 Abs 2 PatG** nennt heute auch die Auskunft (§ 151a PatG); der Klammerausdruck in § 9 Abs 4 nennt nur die Unternehmerhaftung. Gerechnet ist nur das Entgelt.

## Zeitlicher Bereich

* § 7a gilt seit 27. September 2026; davor `none`. § 14a gilt seit 14. November 2007, mit dem Geburtsdatum seit 20. Juli 2022.
* § 18 in der heutigen Fassung gilt seit 20. Juli 2022. Frühere Fassungen nannten auch §§ 6a, 9a, 9b oder 9c, dafür aggressive Praktiken und vergleichende Werbung erst seit 12. Dezember 2007. Sie sind nicht gerechnet.
* § 13 galt bis 28. Jänner 2019 auch für §§ 11 und 12. §§ 17 und 20 sind seit 1984 unverändert.

## Nicht modelliert

* @nicht-modelliert p14a/abs3/satz2-3: Wer die Auskunft bekommt, hält den Anbieter schadlos und hebt eine Kopie des Verlangens drei Jahre auf. Ab wann die drei Jahre laufen, sagt das Gesetz nicht.
* Die Höhe des Entgelts, des Schadens und des Gewinns; der Inhalt der Rechnungslegung.
* Die Verjährung von Schadenersatz außerhalb des § 9: `ABGB.VerjaehrungSchadenersatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7a Abs 1 und 4, 9 Abs 3 bis 5, 13, 14a, 17, 18, 20 UWG, OGH RS0079818, RS0079839, RS0079628, RS0079491, RS0079953, RS0079954, RS0130385 (Haftung des Inhabers und der Organe, mehrere Schuldige, Verjährung, Auskunft, Klage gegen Abmahnmissbrauch, Entgelt bei Kennzeichen) | `uwg_inhaber_haftet`, `uwg_inhaber_liste`, `uwg_organ_haftet`, `uwg_mehrere_haften_ganz`, `uwg_sechs_monate`, `uwg_solange_es_dauert`, `uwg_verjaehrung_grenzfaelle`, `uwg_auskunft`, `uwg_auskunft_daten`, `uwg_gegen_abmahner`, `uwg_unterlassung_und_ersatz`, `uwg_verpackung`, `uwg_entgelt_ohne_schuld`, `uwg_betrieb_zahlt_entgelt`, `uwg_rechnungslegung_unterbricht`, `uwg_geldklage_grenzfaelle`, `uwg_fuenf_jahre_geduldet`

namespace AustrianLawLean.UWG.HaftungUndFristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist neinWirdOffen)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Haftung des Inhabers (§ 18) -/

/-- Was verlangt wird. -/
inductive Anspruch where
  /-- Aufhören. -/
  | unterlassung
  /-- Ersatz des Schadens. -/
  | schadenersatz
  deriving DecidableEq, Repr

/-- Der Verstoß, geordnet nach der Liste in § 18. -/
inductive Verstoss where
  /-- §§ 1, 1a, 2, 2a: unlautere, aggressive oder irreführende Praktik, vergleichende Werbung. -/
  | unlautereWerbung
  /-- § 7: Herabsetzung. -/
  | herabsetzung
  /-- § 9: Missbrauch von Kennzeichen. -/
  | kennzeichen
  /-- § 10 Abs 1: Bestechen von Bediensteten. -/
  | bestechen
  /-- § 10 Abs 2: Bedienstete lassen sich bestechen. -/
  | bestechenLassen
  /-- § 11 Abs 1: Bedienstete verraten ein Geheimnis. -/
  | geheimnisverrat
  /-- § 11 Abs 2 oder § 12: jemand verwertet ein Geheimnis oder anvertraute Vorlagen. -/
  | geheimnisverwertung
  /-- § 26c: rechtswidriger Umgang mit einem Geschäftsgeheimnis. -/
  | geschaeftsgeheimnis
  deriving DecidableEq, Repr

/-- § 18 Satz 1: Steht der Verstoß in der Liste? -/
def Verstoss.inListe : Verstoss → Bool
  | .bestechenLassen | .geheimnisverrat | .geschaeftsgeheimnis => false
  | _ => true

/-- Wer den Verstoß begangen hat. -/
inductive Taeter where
  /-- Ein Arbeitnehmer. Eine eigene Befugnis braucht er nicht (OGH RS0079839). -/
  | arbeitnehmer
  /-- Jemand anderer, etwa ein Agent, ein beauftragtes Unternehmen oder ein Händler. `abstellbar`: Der Inhaber kann das Verhalten auf Grund des Rechtsverhältnisses rechtlich verhindern (OGH RS0079628, RS0079809). -/
  | andere (abstellbar : Wertung)
  deriving DecidableEq, Repr

/-- § 18: Haftet der Inhaber für den Verstoß eines anderen? `geschaeftlich`: Die Tätigkeit liegt im geschäftlichen Bereich des Unternehmens (OGH RS0079839, RS0115631). `kenntnis`: Der Inhaber wusste davon oder musste davon wissen. Hat er selbst mitgewirkt, haftet er schon ohne § 18.
    * @key p18 -/
def inhaberHaftet (a : Anspruch) (v : Verstoss) (t : Taeter) (geschaeftlich kenntnis : Wertung) : Ausgang :=
  let imBetrieb := und geschaeftlich (match t with | .arbeitnehmer => .ja | .andere abstellbar => abstellbar)
  let schuld := match a with | .unterlassung => .ja | .schadenersatz => kenntnis
  folgeWenn (und (ofBool v.inListe) (und imBetrieb schuld))

/-- Ein Verkäufer führt Kunden in die Irre, die Chefin weiß nichts davon: Der Betrieb muss es trotzdem abstellen, Schadenersatz schuldet er nach § 18 nicht. Für einen selbständigen Händler haftet der Hersteller nur, wenn er dessen Werbung rechtlich verhindern kann. -/
theorem uwg_inhaber_haftet :
    inhaberHaftet .unterlassung .unlautereWerbung .arbeitnehmer .ja .nein = .besteht ∧ inhaberHaftet .schadenersatz .unlautereWerbung .arbeitnehmer .ja .nein = .nichtGeregelt ∧ inhaberHaftet .schadenersatz .unlautereWerbung .arbeitnehmer .ja .ja = .besteht ∧ inhaberHaftet .schadenersatz .unlautereWerbung .arbeitnehmer .ja .offen = .offen ∧
    inhaberHaftet .unterlassung .unlautereWerbung (.andere .ja) .ja .nein = .besteht ∧ inhaberHaftet .unterlassung .unlautereWerbung (.andere .nein) .ja .ja = .nichtGeregelt ∧ inhaberHaftet .unterlassung .unlautereWerbung .arbeitnehmer .nein .ja = .nichtGeregelt := by
  decide

/-- Lässt sich ein Mitarbeiter bestechen oder verrät er ein Geheimnis, haftet sein Betrieb dafür nicht nach § 18, wohl aber der Betrieb, der besticht oder das Geheimnis verwertet. -/
theorem uwg_inhaber_liste :
    [Verstoss.unlautereWerbung, .herabsetzung, .kennzeichen, .bestechen, .geheimnisverwertung].all (fun v => inhaberHaftet .unterlassung v .arbeitnehmer .ja .nein = .besteht) = true ∧
    [Verstoss.bestechenLassen, .geheimnisverrat, .geschaeftsgeheimnis].all (fun v => inhaberHaftet .unterlassung v .arbeitnehmer .ja .ja = .nichtGeregelt) = true := by
  decide

/-- Haftet die Geschäftsführerin (oder ein anderes leitendes Organ) auch selbst? `beteiligt`: Sie hat mitgewirkt. `kannte`: Der Verstoß wurde ihr bekannt. `konnteVerhindern`: Sie hätte ihn als Organ verhindern können. OGH RS0079491; § 18 selbst gilt nur für den Inhaber, bei einer Gesellschaft also für diese (OGH RS0079752).
    * Keine Stelle des Gesetzes. -/
def organHaftet (beteiligt kannte konnteVerhindern : Wertung) : Ausgang :=
  folgeWenn (oder beteiligt (und kannte konnteVerhindern))

/-- Die Geschäftsführerin haftet, wenn sie mitgemacht hat oder wenn sie den Verstoß kannte und nicht verhindert hat, obwohl sie es konnte. -/
theorem uwg_organ_haftet :
    organHaftet .ja .nein .nein = .besteht ∧ organHaftet .nein .ja .ja = .besteht ∧ organHaftet .nein .ja .nein = .nichtGeregelt ∧ organHaftet .nein .nein .ja = .nichtGeregelt ∧ organHaftet .nein .offen .ja = .offen := by
  decide

/-! ## Mehrere Schuldige (§ 17) -/

/-- § 17: Wie viel kann der Geschädigte von einem der Verantwortlichen noch verlangen? `anteil`: sein Anteil im Verhältnis zu den anderen. `bezahlt`: was schon jemand von ihnen bezahlt hat. Gilt für den Schaden, nicht für die Unterlassung (OGH RS0079591). Beträge in Cent.
    * @key p17 -/
def nochForderbarCent (schaden anteil : Nat) (bezahlt : List Nat) : Nat :=
  ABGB.SchadenMehrere.haftungCent .solidarisch schaden anteil - bezahlt.sum

/-- 9000 Euro Schaden, drei Verantwortliche: Jeder schuldet alles, gleich wie groß sein Anteil ist. Hat einer 5000 bezahlt, schulden alle noch 4000. Mehr als den Schaden gibt es nicht. -/
theorem uwg_mehrere_haften_ganz :
    nochForderbarCent 900000 300000 [] = 900000 ∧ nochForderbarCent 900000 300000 [500000] = 400000 ∧ nochForderbarCent 900000 300000 [500000, 400000] = 0 ∧ nochForderbarCent 900000 900000 [500000] = 400000 ∧ nochForderbarCent 900000 0 [500000] = 400000 := by
  decide

/-! ## Verjährung (§ 20) -/

/-- Der gesetzwidrige Zustand. `abstellbar`: Der Verletzer kann ihn beenden; sonst ist es kein Dauerzustand (OGH RS0130385). -/
inductive Zustand where
  /-- Eine einzelne Handlung, etwa ein Inserat. -/
  | einmalig
  /-- Er besteht am Tag der Klage noch, etwa ein Text auf der Website. -/
  | dauertAn (abstellbar : Wertung)
  /-- Er hat an diesem Tag aufgehört. -/
  | beendet (ende : Datum) (abstellbar : Wertung)
  deriving DecidableEq, Repr

/-- § 20: Ist eine Klage auf Unterlassung (oder Beseitigung) an diesem Tag noch rechtzeitig? Sechs Monate, seit der Berechtigte Verstoß und Verletzer kennt (`kenntnis`; `none`: noch nicht), längstens drei Jahre seit dem Verstoß. Beide Fristen laufen erst, wenn der Zustand aufhört (OGH RS0079953, RS0079954). Bei einer späteren Ausdehnung der Klage zählt für den neuen Teil deren Tag (OGH RS0104576). `hemmung`: Hemmung oder Unterbrechung ist behauptet; dann ist eine abgelaufene Frist `offen`. `none`: Die Tage passen nicht zusammen.
    * @key p20 -/
def unterlassungRechtzeitig (verletzung : Datum) (kenntnis : Option Datum) (z : Zustand) (hemmung : Bool) (klage : Datum) : Option Wertung :=
  let abTag (beginn : Datum) : Wertung :=
    let kurz : Wertung := match kenntnis with
      | none => .ja
      | some k => inFrist (argKalender .offen) ((if Datum.lt k beginn then beginn else k).plusMonate 6) klage
    neinWirdOffen (und kurz (inFrist (argKalender .offen) (beginn.plusJahre 3) klage)) hemmung
  let je (abstellbar mit : Wertung) : Wertung := match abstellbar with
    | .ja => mit
    | .nein => abTag verletzung
    | .offen => if mit = abTag verletzung then mit else .offen
  let unmoeglich := Datum.lt klage verletzung || kenntnis.any (Datum.lt · verletzung) || (match z with | .beendet e _ => Datum.lt e verletzung || Datum.lt klage e | _ => false)
  if unmoeglich then none
  else some (match z with
    | .einmalig => abTag verletzung
    | .dauertAn ab => je ab .ja
    | .beendet e ab => je ab (abTag e))

/-- Inserat am 4. März 2026, bekannt seit 12. März: Klagen kann man bis 14. September (der 12. ist ein Samstag). Wer nichts weiß, hat drei Jahre, bis 5. März 2029 (der 4. ist ein Sonntag). Kenntnis kurz vor Ende verlängert die drei Jahre nicht. -/
theorem uwg_sechs_monate :
    let v : Datum := ⟨2026, 3, 4⟩; let k := some (⟨2026, 3, 12⟩ : Datum)
    unterlassungRechtzeitig v k .einmalig false ⟨2026, 9, 14⟩ = some .ja ∧ unterlassungRechtzeitig v k .einmalig false ⟨2026, 9, 15⟩ = some .nein ∧ unterlassungRechtzeitig v k .einmalig true ⟨2026, 9, 15⟩ = some .offen ∧
    unterlassungRechtzeitig v none .einmalig false ⟨2029, 3, 5⟩ = some .ja ∧ unterlassungRechtzeitig v none .einmalig false ⟨2029, 3, 6⟩ = some .nein ∧ unterlassungRechtzeitig v (some ⟨2029, 2, 1⟩) .einmalig false ⟨2029, 3, 6⟩ = some .nein ∧
    unterlassungRechtzeitig v (some ⟨2026, 3, 3⟩) .einmalig false ⟨2026, 9, 1⟩ = none ∧ unterlassungRechtzeitig v k .einmalig false ⟨2026, 3, 3⟩ = none := by
  decide

/-- Steht die falsche Werbung noch auf der Website, ist der Anspruch auch nach Jahren nicht verjährt. Danach laufen die Fristen erst ab dem Tag der Löschung. Kann der Werbende die Werbung gar nicht abstellen, zählt der erste Tag. -/
theorem uwg_solange_es_dauert :
    let v : Datum := ⟨2020, 5, 4⟩; let k := some (⟨2020, 6, 2⟩ : Datum); let weg : Datum := ⟨2026, 4, 1⟩
    unterlassungRechtzeitig v k (.dauertAn .ja) false ⟨2026, 9, 1⟩ = some .ja ∧ unterlassungRechtzeitig v k (.dauertAn .nein) false ⟨2026, 9, 1⟩ = some .nein ∧ unterlassungRechtzeitig v k (.dauertAn .offen) false ⟨2026, 9, 1⟩ = some .offen ∧ unterlassungRechtzeitig v k (.dauertAn .offen) false ⟨2020, 9, 1⟩ = some .ja ∧
    unterlassungRechtzeitig v k (.beendet weg .ja) false ⟨2026, 10, 1⟩ = some .ja ∧ unterlassungRechtzeitig v k (.beendet weg .ja) false ⟨2026, 10, 2⟩ = some .nein ∧ unterlassungRechtzeitig v k (.beendet weg .nein) false ⟨2026, 10, 1⟩ = some .nein ∧
    unterlassungRechtzeitig v none (.beendet weg .ja) false ⟨2029, 4, 3⟩ = some .ja ∧ unterlassungRechtzeitig v none (.beendet weg .ja) false ⟨2029, 4, 4⟩ = some .nein ∧
    unterlassungRechtzeitig v k (.beendet ⟨2020, 5, 3⟩ .ja) false ⟨2026, 9, 1⟩ = none ∧ unterlassungRechtzeitig v k (.beendet weg .ja) false ⟨2026, 3, 31⟩ = none := by
  decide

/-- Klagen kann man schon am Tag des Verstoßes. Endet eine Frist am Karfreitag, ist der Dienstag nach Ostern `offen`. War der Zustand nicht abstellbar, zählt der Verstoß und nicht das Ende. -/
theorem uwg_verjaehrung_grenzfaelle :
    let v : Datum := ⟨2026, 3, 30⟩
    unterlassungRechtzeitig v (some v) .einmalig false v = some .ja ∧ unterlassungRechtzeitig v (some v) (.beendet v .ja) false v = some .ja ∧ unterlassungRechtzeitig v (some v) (.beendet ⟨2026, 3, 31⟩ .nein) false ⟨2026, 4, 1⟩ = some .ja ∧
    unterlassungRechtzeitig v (some ⟨2026, 9, 26⟩) .einmalig false ⟨2027, 3, 26⟩ = some .ja ∧ unterlassungRechtzeitig v (some ⟨2026, 9, 26⟩) .einmalig false ⟨2027, 3, 30⟩ = some .offen ∧ unterlassungRechtzeitig v (some ⟨2026, 9, 26⟩) .einmalig false ⟨2027, 3, 31⟩ = some .nein ∧
    unterlassungRechtzeitig v none .einmalig false ⟨2029, 3, 30⟩ = some .ja ∧ unterlassungRechtzeitig v none .einmalig false ⟨2029, 4, 3⟩ = some .offen ∧ unterlassungRechtzeitig v none .einmalig false ⟨2029, 4, 4⟩ = some .nein := by
  decide

/-! ## Auskunft über den Inhaber eines Postfachs oder einer Nummer (§ 14a) -/

/-- Wer die Auskunft verlangt. -/
inductive Auskunftswerber where
  /-- Arbeiterkammer, Wirtschaftskammer, Landwirtschaftskammern oder Gewerkschaftsbund (§ 14 Abs 1 Satz 2). -/
  | kammerOderOegb
  /-- Bundeswettbewerbsbehörde (§ 14 Abs 1 Satz 2). -/
  | bundeswettbewerbsbehoerde
  /-- Verein für Konsumenteninformation (§ 14 Abs 1 Satz 3). -/
  | vki
  /-- Schutzverband gegen unlauteren Wettbewerb. -/
  | schutzverband
  /-- Ein Mitbewerber, ein anderer Unternehmerverband oder ein Verbraucher. -/
  | andere
  deriving DecidableEq, Repr

/-- Das Verlangen nach § 14a. -/
structure Verlangen where
  /-- Wer die Auskunft verlangt. -/
  werber : Auskunftswerber
  /-- Das Verlangen ist schriftlich. -/
  schriftlich : Bool
  /-- Abs 2: Es nennt die Gründe für den Verdacht und legt dar, dass die Daten für die Rechtsverfolgung nötig sind, nur dafür verwendet werden und nicht allgemein zugänglich sind. -/
  begruendet : Bool
  /-- Es geht um ein inländisches Postfach oder eine inländische Telefonnummer, die in keinem allgemein zugänglichen Verzeichnis steht. -/
  postfachOderGeheimnummer : Bool
  /-- Der Anbieter hat die Daten ohne weitere Nachforschungen. -/
  vorhanden : Bool
  /-- Es besteht der begründete Verdacht einer Praktik nach §§ 1, 1a oder 2. -/
  verdacht : Wertung
  deriving DecidableEq, Repr

/-- § 14a Abs 1 und 2: Muss der Post- oder Telekomanbieter Auskunft geben? Fehlt die Begründung, ist der Anspruch verloren (`ausgeschlossen`). Müsste der Anbieter erst nachforschen, ist er dazu nicht verpflichtet, auch `ausgeschlossen`.
    * @key p14a/abs1
    * @key p14a/abs2 -/
def Verlangen.auskunft (v : Verlangen) : Ausgang :=
  if v.werber = .andere || !v.schriftlich || !v.postfachOderGeheimnummer then .nichtGeregelt
  else if !v.begruendet || !v.vorhanden then .ausgeschlossen
  else folgeWenn v.verdacht

/-- § 14a Abs 3 Satz 1: Muss, wer die Auskunft bekommt, die angemessenen Kosten zahlen? Die Bundeswettbewerbsbehörde nicht. `none`: Diese Person kann keine Auskunft verlangen.
    * @key p14a/abs3/satz1 -/
def Auskunftswerber.zahltKosten : Auskunftswerber → Option Bool
  | .andere => none
  | .bundeswettbewerbsbehoerde => some false
  | _ => some true

/-- Die Daten in § 14a. -/
inductive Nutzerdatum where
  /-- Name. -/
  | name
  /-- Anschrift. -/
  | anschrift
  /-- Geburtsdatum. -/
  | geburtsdatum
  deriving DecidableEq, Repr

/-- § 14a Abs 1: Welche Daten muss der Anbieter an diesem Tag nennen? Das Geburtsdatum erst seit 20. Juli 2022. `none`: Die Bestimmung galt noch nicht.
    * @key p14a/abs1/satz1 -/
def auskunftsdaten (tag : Datum) : Option (List Nutzerdatum) :=
  if Datum.lt tag ⟨2007, 11, 14⟩ then none
  else if Datum.lt tag ⟨2022, 7, 20⟩ then some [.name, .anschrift]
  else some [.name, .geburtsdatum, .anschrift]

/-- Der Konsumentenschutz fragt den Telefonanbieter schriftlich, wem eine geheime Nummer gehört. -/
def geheimeNummer : Verlangen := ⟨.vki, true, true, true, true, .ja⟩

/-- Die Arbeiterkammer, der VKI oder der Schutzverband erfahren, wem eine geheime Nummer gehört. Verbraucher und Mitbewerber haben diesen Anspruch nicht. Ohne Begründung gibt es keine Auskunft. -/
theorem uwg_auskunft :
    geheimeNummer.auskunft = .besteht ∧ [Auskunftswerber.kammerOderOegb, .bundeswettbewerbsbehoerde, .schutzverband].all (fun w => { geheimeNummer with werber := w }.auskunft = .besteht) = true ∧ { geheimeNummer with werber := .andere }.auskunft = .nichtGeregelt ∧
    { geheimeNummer with begruendet := false }.auskunft = .ausgeschlossen ∧ { geheimeNummer with schriftlich := false }.auskunft = .nichtGeregelt ∧ { geheimeNummer with postfachOderGeheimnummer := false }.auskunft = .nichtGeregelt ∧ { geheimeNummer with vorhanden := false }.auskunft = .ausgeschlossen ∧ { geheimeNummer with verdacht := .offen }.auskunft = .offen ∧
    [Auskunftswerber.kammerOderOegb, .bundeswettbewerbsbehoerde, .vki, .schutzverband, .andere].map (·.zahltKosten) = [some true, some false, some true, some true, none] := by
  decide

/-- Das Geburtsdatum kam am 20. Juli 2022 dazu. -/
theorem uwg_auskunft_daten :
    auskunftsdaten ⟨2007, 11, 13⟩ = none ∧ auskunftsdaten ⟨2007, 11, 14⟩ = some [.name, .anschrift] ∧ auskunftsdaten ⟨2022, 7, 19⟩ = some [.name, .anschrift] ∧ auskunftsdaten ⟨2022, 7, 20⟩ = some [.name, .geburtsdatum, .anschrift] := by
  decide

/-! ## Klage wegen Bestechung und wegen missbräuchlicher Abmahnung (§§ 13, 7a) -/

/-- § 13 und § 7a Abs 1: Besteht der Anspruch? `verstoss`: Jemand hat § 10 verletzt oder rechtsmissbräuchlich abgemahnt (`Ansprueche.missbraeuchlicheAbmahnung`). Schadenersatz gibt es bei Verschulden; § 7a sagt das selbst, bei § 13 folgt es aus § 1295 ABGB.
    * @key p13
    * @key p7a/abs1 -/
def Anspruch.nach13Oder7a (a : Anspruch) (verstoss verschulden : Wertung) : Ausgang :=
  folgeWenn (match a with
    | .unterlassung => verstoss
    | .schadenersatz => und verstoss verschulden)

/-- Wer gegen den Abmahner vorgehen will. -/
inductive Abmahngegner where
  /-- Der Abgemahnte selbst. -/
  | abgemahnter
  /-- Eine der Klägerinnen aus § 14. -/
  | stelle (k : Ansprueche.Kl)
  deriving DecidableEq, Repr

/-- § 7a Abs 4: Kann diese Person verlangen, dass rechtsmissbräuchliche Abmahnungen aufhören? `beruehrt`: Der Unternehmerverband vertritt Interessen, die berührt sind. `none` vor dem 27. September 2026: Die Bestimmung galt noch nicht.
    * @key p7a/abs4 -/
def Abmahngegner.nach7a (g : Abmahngegner) (beruehrt : Wertung) (tag : Datum) : Option Ausgang :=
  if Datum.lt tag ⟨2026, 9, 27⟩ then none
  else some (match g with
    | .stelle .kammerOderBehoerde | .stelle .vki => .besteht
    | .stelle .vereinigung => folgeWenn beruehrt
    | _ => .nichtGeregelt)

/-- Massenabmahner können nach § 7a von den Kammern, der Wettbewerbsbehörde, dem VKI und Unternehmerverbänden geklagt werden, auf Unterlassung. Den Abgemahnten nennt § 7a Abs 4 nicht. -/
theorem uwg_gegen_abmahner :
    let t : Datum := ⟨2026, 9, 27⟩
    (Abmahngegner.stelle .kammerOderBehoerde).nach7a .nein t = some .besteht ∧ (Abmahngegner.stelle .vki).nach7a .nein t = some .besteht ∧ (Abmahngegner.stelle .vereinigung).nach7a .ja t = some .besteht ∧ (Abmahngegner.stelle .vereinigung).nach7a .offen t = some .offen ∧ (Abmahngegner.stelle .mitbewerber).nach7a .ja t = some .nichtGeregelt ∧ (Abmahngegner.stelle .auslaendischeStelle).nach7a .ja t = some .nichtGeregelt ∧ Abmahngegner.abgemahnter.nach7a .ja t = some .nichtGeregelt ∧
    (Abmahngegner.stelle .vki).nach7a .nein ⟨2026, 9, 26⟩ = none := by
  decide

/-- Wer Mitarbeiter eines anderen besticht oder missbräuchlich abmahnt, muss das unterlassen und bei Verschulden den Schaden ersetzen. -/
theorem uwg_unterlassung_und_ersatz :
    Anspruch.unterlassung.nach13Oder7a .ja .nein = .besteht ∧ Anspruch.schadenersatz.nach13Oder7a .ja .nein = .nichtGeregelt ∧ Anspruch.schadenersatz.nach13Oder7a .ja .ja = .besteht ∧ Anspruch.schadenersatz.nach13Oder7a .ja .offen = .offen ∧ Anspruch.unterlassung.nach13Oder7a .nein .ja = .nichtGeregelt := by
  decide

/-! ## Aufmachung, Entgelt und Verwirkung bei Kennzeichen (§ 9 Abs 3 bis 5) -/

/-- § 9 Abs 3 mit Abs 1 und 2: Bestehen Ansprüche, wenn jemand die Aufmachung eines Unternehmens nachmacht (Logo, Verpackung, Geschäftspapier)? `zurUnterscheidung`: Sie soll das Unternehmen von anderen unterscheiden. `bekannt`: Die beteiligten Kreise sehen darin das Kennzeichen dieses Unternehmens. `verwechslung`: Der Nachahmer benützt sie geschäftlich so, dass man die Unternehmen verwechseln kann. `wissenMuessen`: Er wusste das oder musste es wissen.
    * @key p9/abs3 -/
def Anspruch.wegenAufmachung (a : Anspruch) (zurUnterscheidung bekannt verwechslung wissenMuessen : Wertung) : Ausgang :=
  let verstoss := und (und zurUnterscheidung bekannt) verwechslung
  folgeWenn (match a with
    | .unterlassung => verstoss
    | .schadenersatz => und verstoss wissenMuessen)

/-- Eine nachgemachte Verpackung ist erst verboten, wenn die Kunden das Original dem Unternehmen zuordnen und die beiden verwechseln können. -/
theorem uwg_verpackung :
    Anspruch.unterlassung.wegenAufmachung .ja .ja .ja .nein = .besteht ∧ Anspruch.unterlassung.wegenAufmachung .ja .nein .ja .ja = .nichtGeregelt ∧ Anspruch.unterlassung.wegenAufmachung .nein .ja .ja .ja = .nichtGeregelt ∧ Anspruch.unterlassung.wegenAufmachung .ja .ja .nein .ja = .nichtGeregelt ∧ Anspruch.unterlassung.wegenAufmachung .ja .offen .ja .ja = .offen ∧
    Anspruch.schadenersatz.wegenAufmachung .ja .ja .ja .nein = .nichtGeregelt ∧ Anspruch.schadenersatz.wegenAufmachung .ja .ja .ja .ja = .besteht := by
  decide

/-- Was der Inhaber eines Namens oder einer Aufmachung verlangen kann, wenn ein anderer sie missbraucht. -/
inductive Geldanspruch where
  /-- Ein angemessenes Entgelt, wie für eine Erlaubnis (§ 150 Abs 1 PatG). -/
  | entgelt
  /-- Statt des Entgelts Schadenersatz (§ 9 Abs 2 UWG). -/
  | schadenersatz
  /-- Statt des Entgelts der Gewinn des Verletzers (§ 150 Abs 2 lit b PatG). -/
  | gewinn
  /-- Rechnungslegung (§ 151 PatG). -/
  | rechnungslegung
  /-- Das Doppelte des Entgelts ohne Nachweis eines Schadens (§ 150 Abs 3 PatG); darauf verweist § 9 Abs 4 nicht. -/
  | doppeltesEntgelt
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 1 mit §§ 150, 151 PatG: Besteht der Anspruch? `missbrauch`: Ein Verstoß gegen § 9 Abs 1 oder 3 liegt vor. `schuld`: Der Verletzer wusste oder musste wissen, dass man die Zeichen verwechseln kann.
    * @key p9/abs4/satz1 -/
def Geldanspruch.besteht (g : Geldanspruch) (missbrauch schuld : Wertung) : Ausgang :=
  match g with
  | .entgelt | .rechnungslegung => folgeWenn missbrauch
  | .schadenersatz | .gewinn => folgeWenn (und missbrauch schuld)
  | .doppeltesEntgelt => .nichtGeregelt

/-- Wer einen fremden Firmennamen benützt, zahlt auch ohne Schuld ein angemessenes Entgelt. Seinen Gewinn schuldet er nur bei Schuld. Das doppelte Entgelt gibt es bei der registrierten Marke, hier nicht. -/
theorem uwg_entgelt_ohne_schuld :
    [Geldanspruch.entgelt, .rechnungslegung, .schadenersatz, .gewinn, .doppeltesEntgelt].map (·.besteht .ja .nein) = [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt] ∧
    [Geldanspruch.entgelt, .rechnungslegung, .schadenersatz, .gewinn, .doppeltesEntgelt].map (·.besteht .ja .ja) = [.besteht, .besteht, .besteht, .besteht, .nichtGeregelt] ∧
    Geldanspruch.entgelt.besteht .nein .ja = .nichtGeregelt ∧ Geldanspruch.gewinn.besteht .ja .offen = .offen ∧ (MarkSchG.Verletzung.ansprueche true .grob).doppeltesEntgelt = true := by
  decide

/-- Wer nach einem Missbrauch im Betrieb zahlen soll. -/
inductive Schuldner where
  | inhaberDesBetriebs
  | mitarbeiterOderBeauftragter
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 1 mit § 152 Abs 2 PatG: Ein Mitarbeiter oder Beauftragter hat das Kennzeichen im Betrieb missbraucht. Schuldet `s` das Entgelt und die Rechnungslegung? Beides trifft »nur den Inhaber des Unternehmens, es sei denn, dass dieser von der Patentverletzung weder wusste noch daraus einen Vorteil erlangt hat«. Ob dann der Mitarbeiter selbst zahlt, sagt § 152 nicht: `offen`.
    * @key p9/abs4/satz1 -/
def Schuldner.schuldetEntgelt (s : Schuldner) (missbrauch wusste vorteil : Wertung) : Ausgang :=
  let trifftInhaber := oder wusste vorteil
  match s with
  | .inhaberDesBetriebs => folgeWenn (und missbrauch trifftInhaber)
  | .mitarbeiterOderBeauftragter => match missbrauch, trifftInhaber with
    | .nein, _ => .nichtGeregelt
    | .ja, .ja => .ausgeschlossen
    | _, _ => .offen

/-- Missbraucht ein Mitarbeiter einen fremden Firmennamen, zahlt der Betrieb und nicht der Mitarbeiter. Hat der Inhaber nichts gewusst und nichts davon gehabt, zahlt er nicht. -/
theorem uwg_betrieb_zahlt_entgelt :
    Schuldner.inhaberDesBetriebs.schuldetEntgelt .ja .ja .nein = .besteht ∧ Schuldner.inhaberDesBetriebs.schuldetEntgelt .ja .nein .ja = .besteht ∧ Schuldner.inhaberDesBetriebs.schuldetEntgelt .ja .nein .nein = .nichtGeregelt ∧ Schuldner.inhaberDesBetriebs.schuldetEntgelt .ja .nein .offen = .offen ∧ Schuldner.inhaberDesBetriebs.schuldetEntgelt .nein .ja .ja = .nichtGeregelt ∧
    Schuldner.mitarbeiterOderBeauftragter.schuldetEntgelt .ja .nein .ja = .ausgeschlossen ∧ Schuldner.mitarbeiterOderBeauftragter.schuldetEntgelt .ja .nein .nein = .offen ∧ Schuldner.mitarbeiterOderBeauftragter.schuldetEntgelt .offen .ja .ja = .offen ∧ Schuldner.mitarbeiterOderBeauftragter.schuldetEntgelt .nein .ja .ja = .nichtGeregelt := by
  decide

/-- § 9 Abs 4 Satz 2 und 3 mit § 1489 ABGB: Ist eine Klage auf Geld oder Rechnungslegung am Tag `klage` noch rechtzeitig? Drei Jahre ab Kenntnis (`ABGB.VerjaehrungSchadenersatz.klageRechtzeitig`). Eine frühere, rechtzeitige Klage auf Rechnungslegung unterbricht die Frist. `fortgesetzt`: Diese Klage wird gehörig fortgesetzt oder war erfolgreich (§ 1497 ABGB). `none`: Die Klage auf Rechnungslegung kam erst nach der Geldklage.
    * @key p9/abs4/satz2-3 -/
def geldklageRechtzeitig (f : ABGB.VerjaehrungSchadenersatz.Fall) (rechnungslegungsklage : Option Datum) (fortgesetzt : Wertung) (klage : Datum) : Option Wertung :=
  let am (d : Datum) := ABGB.VerjaehrungSchadenersatz.klageRechtzeitig (argKalender .offen) f d false
  match rechnungslegungsklage with
  | none => some (am klage)
  | some r => if Datum.lt klage r then none else some (oder (am klage) (und (am r) fortgesetzt))

/-- Der Missbrauch eines Firmennamens am 2. März 2026, bekannt seit 5. März. -/
def namensmissbrauch : ABGB.VerjaehrungSchadenersatz.Fall :=
  let k : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2026, 3, 5⟩ }
  { handlung := ⟨2026, 3, 2⟩, schadenseintritt := ⟨2026, 3, 2⟩, schaden := k, schaediger := k, ursache := k, geburt := .volljaehrig, hindernis := .keines }

/-- Geld kann man drei Jahre lang verlangen, bis 5. März 2029. Wer vorher auf Rechnungslegung klagt und diese Klage gehörig fortsetzt (§ 1497 ABGB), wahrt die Frist auch für das Geld. -/
theorem uwg_rechnungslegung_unterbricht :
    geldklageRechtzeitig namensmissbrauch none .nein ⟨2029, 3, 5⟩ = some .ja ∧ geldklageRechtzeitig namensmissbrauch none .ja ⟨2029, 3, 6⟩ = some .nein ∧
    geldklageRechtzeitig namensmissbrauch (some ⟨2029, 3, 5⟩) .ja ⟨2030, 1, 8⟩ = some .ja ∧ geldklageRechtzeitig namensmissbrauch (some ⟨2029, 3, 6⟩) .ja ⟨2030, 1, 8⟩ = some .nein ∧ geldklageRechtzeitig namensmissbrauch (some ⟨2029, 3, 5⟩) .nein ⟨2030, 1, 8⟩ = some .nein ∧ geldklageRechtzeitig namensmissbrauch (some ⟨2029, 3, 5⟩) .offen ⟨2030, 1, 8⟩ = some .offen ∧ geldklageRechtzeitig namensmissbrauch (some ⟨2028, 2, 2⟩) .ja ⟨2028, 2, 1⟩ = none := by
  decide

/-- Geld und Rechnungslegung kann man am selben Tag einklagen. Enden die drei Jahre am Karfreitag, ist der Dienstag nach Ostern `offen`. -/
theorem uwg_geldklage_grenzfaelle :
    let k : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2026, 3, 30⟩ }
    let f := { namensmissbrauch with schaden := k, schaediger := k, ursache := k }
    geldklageRechtzeitig namensmissbrauch (some ⟨2029, 3, 5⟩) .nein ⟨2029, 3, 5⟩ = some .ja ∧
    geldklageRechtzeitig f none .nein ⟨2029, 3, 30⟩ = some .ja ∧ geldklageRechtzeitig f none .nein ⟨2029, 4, 3⟩ = some .offen ∧ geldklageRechtzeitig f none .nein ⟨2029, 4, 4⟩ = some .nein := by
  decide

/-- § 9 Abs 5 mit § 58 Abs 1 MSchG: Kann sich der Inhaber eines älteren Namens oder Kennzeichens noch gegen das jüngere Zeichen wehren? `duldung`: So viele Monate hat er dessen Benutzung ohne Unterbrechung geduldet. `inKenntnis`: Er wusste davon. `boesglaeubig`: Die jüngere Marke wurde bösgläubig angemeldet. § 58 spricht nur von einer jüngeren registrierten Marke; ob das sinngemäß auch für andere jüngere Zeichen gilt, ist `offen`.
    * @key p9/abs5 -/
def kannSichWehren (juengereMarkeRegistriert : Bool) (duldung : Nat) (inKenntnis boesglaeubig : Bool) : Wertung :=
  if MarkSchG.Schutz.kannSichWidersetzen duldung inKenntnis boesglaeubig then .ja
  else if juengereMarkeRegistriert then .nein else .offen

/-- Wer fünf Jahre lang weiß, dass ein anderer eine ähnliche registrierte Marke benutzt, und nichts tut, kann sich nicht mehr wehren. -/
theorem uwg_fuenf_jahre_geduldet :
    kannSichWehren true 59 true false = .ja ∧ kannSichWehren true 60 true false = .nein ∧ kannSichWehren true 60 false false = .ja ∧ kannSichWehren true 60 true true = .ja ∧ kannSichWehren false 60 true false = .offen := by
  decide

end AustrianLawLean.UWG.HaftungUndFristen
