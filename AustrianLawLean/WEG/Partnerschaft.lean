import AustrianLawLean.WEG.Begruendung

/-!
# Eigentümerpartnerschaft und Tod eines Partners (§§ 13, 14 WEG 2002)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. § 13 (`NOR40120311`, in Kraft seit
1. August 2010), § 14 (`NOR40173260`, in Kraft seit 17. August 2015).

Zitate:
* **§ 13 Abs 2 Satz 1 WEG 2002:** „Zur Begründung einer Eigentümerpartnerschaft müssen die Partner
  Eigentümer je eines halben Mindestanteils (im Folgenden „Anteil am Mindestanteil“ genannt) sein; ihre
  Anteile am Mindestanteil dürfen nicht verschieden belastet sein.“
* **§ 13 Abs 3 Satz 1 und 2 WEG 2002:** „Durch das gemeinsame Wohnungseigentum der Partner werden ihre
  Anteile am Mindestanteil so verbunden, dass sie, solange die Eigentümerpartnerschaft besteht, nicht
  getrennt und nur gemeinsam beschränkt, belastet oder der Zwangsvollstreckung unterworfen werden dürfen.
  Die Zwangsvollstreckung auf Grund eines Exekutionstitels, der bloß gegen einen der Partner besteht,
  ist nur im Weg des mit der Pfändung des Anspruchs auf Aufhebung des gemeinsamen Wohnungseigentums zu
  verbindenden Antrags auf Zwangsversteigerung des gesamten Mindestanteils und des damit verbundenen
  gemeinsamen Wohnungseigentums zulässig.“
* **§ 13 Abs 3 Satz 3 und 5 WEG 2002 (Auszug):** „In diesem Exekutionsverfahren ist der Partner, gegen
  den kein Exekutionstitel besteht, Beteiligter; […] überdies kann er gegen diese Exekution Widerspruch
  erheben (§ 37 der Exekutionsordnung), wenn sich die Exekution auf das Wohnungseigentumsobjekt bezieht,
  das ihm zur Befriedigung seines dringenden Wohnbedürfnisses dient.“ und „Jeder der Partner darf seinen
  Anteil am Mindestanteil nur mit Zustimmung des anderen Partners veräußern.“
* **§ 13 Abs 4 und 5 WEG 2002:** „Die Partner haften für alle Verbindlichkeiten aus ihrem gemeinsamen
  Wohnungseigentum zur ungeteilten Hand. Sie dürfen über das gemeinsame Wohnungseigentum und die Nutzung
  des im gemeinsamen Wohnungseigentum stehenden Wohnungseigentumsobjekts nur gemeinsam verfügen.“ und „Die
  mit ihrem gemeinsamen Wohnungseigentum verbundenen Befugnisse zur Mitwirkung an der Entscheidungsfindung
  in der Eigentümergemeinschaft (Äußerungs- und Stimmrecht sowie Minderheitsrechte bei der Willensbildung
  der Eigentümergemeinschaft) stehen den Partnern nur gemeinsam zu.“
* **§ 13 Abs 6 Satz 1, 2, 4 und 5 WEG 2002:** „Der vertragliche Ausschluss einer Klage auf Aufhebung der
  Eigentümerpartnerschaft (§ 830 ABGB) bedarf der Schriftform und ist nur für drei Jahre ab Abschluss der
  jeweiligen Ausschlussvereinbarung rechtswirksam. Ausnahmsweise kann ein solcher Aufhebungsausschluss auch
  für längere Zeit oder unbefristet vereinbart werden, wenn für einen der Partner eine bloß dreijährige
  Bindung aus triftigen Gründen, etwa wegen seines hohen Alters, unzumutbar wäre.“ […] „Sind die Partner
  Ehegatten und dient ihr Wohnungseigentumsobjekt wenigstens einem von ihnen zur Befriedigung seines
  dringenden Wohnbedürfnisses, so ist während der Ehe die Aufhebungsklage des anderen unzulässig.“
* **§ 14 Abs 1 Z 1 bis 3 WEG 2002:** „Beim Tod eines Partners gilt für den Anteil des Verstorbenen –
  unter Ausschluss sonstigen Erwerbs von Todes wegen, aber vorbehaltlich einer abweichenden Vereinbarung
  nach Abs. 5 – Folgendes: 1. Der Anteil des Verstorbenen am Mindestanteil und gemeinsamen
  Wohnungseigentum geht von Gesetzes wegen unmittelbar ins Eigentum des überlebenden Partners über. 2. Der
  Eigentumsübergang tritt jedoch nicht ein, wenn der überlebende Partner innerhalb einer vom
  Verlassenschaftsgericht festzusetzenden angemessenen Frist entweder auf ihn verzichtet oder gemeinsam
  mit den Erben des Verstorbenen unter Zustimmung der Pflichtteilsberechtigten eine Vereinbarung schließt,
  auf Grund derer der Anteil des Verstorbenen einer anderen Person zukommt. 3. Verzichtet der überlebende
  Partner auf den Eigentumsübergang, so hat das Verlassenschaftsgericht eine öffentliche Feilbietung des
  gesamten Mindestanteils und des damit verbundenen Wohnungseigentums durch Versteigerung vorzunehmen.“
* **§ 14 Abs 2 Satz 1 WEG 2002:** „Der überlebende Partner, der den Anteil des Verstorbenen am
  Mindestanteil und Wohnungseigentum gemäß Abs. 1 Z 1 erwirbt, hat der Verlassenschaft nach dem
  Verstorbenen die Hälfte des Verkehrswerts (§ 2 Abs. 2 LBG) des Mindestanteils zu bezahlen
  (Übernahmspreis).“
* **§ 14 Abs 3 Satz 1 bis 3 WEG 2002:** „Ist der überlebende Partner ein Pflichtteilsberechtigter des
  Verstorbenen und war Gegenstand des gemeinsamen Wohnungseigentums eine Wohnung, die dem Überlebenden zur
  Befriedigung seines dringenden Wohnbedürfnisses dient, so gilt Abs. 2 nicht. Wenn aber noch ein anderer
  Pflichtteilsberechtigter vorhanden ist, hat der überlebende Partner ein Viertel des Verkehrswerts des
  Mindestanteils an die Verlassenschaft nach dem Verstorbenen zu bezahlen. Wenn zwar kein anderer
  Pflichtteilsberechtigter vorhanden ist, die Verlassenschaft jedoch ohne eine Zahlung des überlebenden
  Partners überschuldet wäre, hat der Überlebende bis zur Höhe eines Viertels des Verkehrswerts des
  Mindestanteils den zur Deckung der Verbindlichkeiten der Verlassenschaft erforderlichen Betrag an die
  Verlassenschaft zu bezahlen.“
* **§ 14 Abs 4 WEG 2002:** „Die in Abs. 2 und 3 bestimmte Zahlungspflicht des überlebenden Partners kann
  durch letztwillige Verfügung des anderen Partners oder Schenkung auf den Todesfall erlassen werden.“
* **§ 14 Abs 5 Z 1 Satz 1 und 2, Z 2 Satz 1 und 2 WEG 2002:** „Die Partner können durch eine vor einem
  Notar oder unter anwaltlicher Mitwirkung schriftlich geschlossene Vereinbarung bestimmen, dass anstelle
  des gesetzlichen Eigentumsübergangs nach Abs. 1 Z 1 der Anteil des Verstorbenen am Mindestanteil und
  gemeinsamen Wohnungseigentum einer anderen natürlichen Person zukommt. Der durch eine solche
  Vereinbarung Begünstigte erwirbt durch den Erbfall nicht unmittelbar Eigentum am halben Mindestanteil,
  sondern erhält damit erst einen Anspruch auf dessen Übereignung.“ […] „Unterlässt der Begünstigte die
  fristgerechte Verfolgung seines Anspruchs, so tritt der Eigentumsübergang nach Abs. 1 Z 1 mit der
  Rechtsfolge des Abs. 2 oder 3 ein. Gleiches gilt, wenn der Begünstigte den Erbfall nicht erlebt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WEG §14"` (Justiz). Die Treffer betreffen § 14 des WEG 1975 und § 14 Abs 1
WEG 2002 zur Erhaltung (Gewährleistung, thermische Sanierung), nicht den Todesfall einer
Eigentümerpartnerschaft. Rechtssätze zu §§ 13, 14 WEG 2002 (Partnerschaft) fanden sich nicht und werden
nicht zitiert.

## Befunde

* **Der Anteil geht von selbst auf den Überlebenden über (`anteil_ohne_vereinbarung`):** Ohne Vereinbarung
  nach Abs 5 und ohne Verzicht kommt der Anteil des Verstorbenen dem überlebenden Partner zu, gleich was
  ein Testament sagt (§ 14 Abs 1: „unter Ausschluss sonstigen Erwerbs von Todes wegen“).
* **Verzicht führt zur Versteigerung (`verzicht_feilbietung`):** Verzichtet der Überlebende (und gibt es
  keine Vereinbarung mit den Erben), wird der gesamte Mindestanteil versteigert, nicht nur die Hälfte
  des Verstorbenen.
* **Übernahmspreis: höchstens die Hälfte des Verkehrswerts (`uebernahmspreis_hoechstens_haelfte`):** Die
  Zahlung ist nach den Regeln des Abs 2 bis 4 immer höchstens der halbe Verkehrswert des Mindestanteils,
  nie mehr. Bei Verkehrswert 300 000 Euro sind es 150 000 Euro, bei einem überlebenden Pflichtteilsberechtigten
  mit dringendem Wohnbedürfnis und weiteren Pflichtteilsberechtigten 75 000 Euro, ohne weitere
  Pflichtteilsberechtigte und ohne Überschuldung nichts (`uebernahmspreis_beispiele`).
* **Erlass (`erlass_kostet_nichts`):** Ein Erlass nach Abs 4 macht den Übernahmspreis zu null.
* **Zwei Stimmen, eine Stimme (`partner_stimmen_nur_gemeinsam`):** Stimmen die Partner gleich, zählt das;
  stimmen sie verschieden, regelt das Gesetz nicht, was zählt (§ 13 Abs 5 sagt nur, die Befugnisse stehen
  ihnen „nur gemeinsam“ zu); das Modell liefert dann `none`.

## Nicht modelliert

* Die Frist und das Verfahren vor dem Verlassenschaftsgericht (§ 14 Abs 1 Z 2, 4, 5; Abs 7), die
  Rechte des überlebenden Partners als Verwalter (Z 4), die Eintragung im Grundbuch.
* Die Berechnung des Verkehrswerts (§ 2 Abs 2 LBG; der Aufrufer liefert den Betrag in Cent) und die
  Rundung: `Nat`-Division rundet ab, ein Cent weniger Übernahmspreis kann sich ergeben. Das gesetzliche
  Verfahren ist nicht modelliert.
* Der Zahlungsaufschub bis zu fünf Jahre und die Verzinsung (Abs 3 letzter Satz), die einvernehmliche
  Bestimmung des Übernahmspreises (Abs 2 Satz 2), der Abstellplatz (Abs 6).
* Die Vereinbarung nach Abs 5 in allen Einzelheiten: Anmeldefrist, Aussonderung in der Insolvenz,
  Erlöschen bei Tod des Begünstigten nach dem Erbfall (Abs 5 Z 2 letzter Satz). Modelliert ist nur, ob der
  Begünstigte den Erbfall erlebt und seinen Anspruch fristgerecht verfolgt.
* § 13 Abs 6 Satz 4 (unter Ehegatten ist während der Ehe die Aufhebungsklage des anderen unzulässig,
  wenn das Objekt wenigstens einem von ihnen zur Befriedigung des dringenden Wohnbedürfnisses dient):
  zitiert, aber nicht modelliert; `aufhebungsausschlussWirksam` betrifft nur den vertraglichen Ausschluss.
* Aufhebung der Partnerschaft (§ 13 Abs 6 Satz 3: wiederholbare Ausschlussvereinbarung; Satz 6:
  Minderjährigkeit), Exekution und Insolvenz (§ 13 Abs 3 im Einzelnen), die Haftung (Abs 4) und die
  Gesamtrechtsnachfolge in anderen Fällen als dem Tod.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEG.Partnerschaft

/-! ## Begründung, Verfügung, Stimmrecht (§ 13) -/

/-- § 13 Abs 2 Satz 1: Zwei natürliche Personen mit je dem halben Mindestanteil, die nicht verschieden
    belastet sind, können eine Eigentümerpartnerschaft begründen. Der Anteil steht als Bruch
    `anteilZ / anteilN`; die Zahl `anteilZ` ist bei beiden Partnern gleich (halber Mindestanteil, § 5
    Abs 1). Die Belastungen müssen für beide gleich sein (`gleichBelastet`). -/
def kannBegruenden (natuerlich gleichBelastet : Bool) (anteilZ anteilN nutzwert summe : Nat) : Bool :=
  Begruendung.kannPartnerschaftErwerben natuerlich anteilZ anteilZ anteilN nutzwert summe &&
    gleichBelastet

/-- Eine Partnerschaft mit je 15 von 100 bei Nutzwerten 60 von 200 ist möglich; verschiedene
    Belastungen oder ein zu großer Anteil (16 statt 15 von 100) verhindern sie. Ungleiche Anteile der beiden
    Partner lässt `kannBegruenden` nicht zu, weil es nur einen Anteil für beide nimmt. -/
theorem partnerschaft_begruenden_beispiele :
    kannBegruenden true true 15 100 60 200 = true ∧
    kannBegruenden true false 15 100 60 200 = false ∧
    kannBegruenden true true 16 100 60 200 = false := by decide

/-- § 13 Abs 3 Satz 5: Ein Partner darf seinen Anteil am Mindestanteil nur mit Zustimmung des anderen
    veräußern. -/
def darfVeraeussern (partnerStimmtZu : Bool) : Bool := partnerStimmtZu

/-- § 13 Abs 3 Satz 3 und 4: Ein Partner, gegen den kein Exekutionstitel besteht, kann Widerspruch
    nach § 37 EO erheben, wenn sich die Exekution auf das Wohnungseigentumsobjekt bezieht, das ihm zur
    Befriedigung seines dringenden Wohnbedürfnisses dient. -/
def kannWiderspruchErheben (titelNurGegenAnderenPartner wohnbeduerfnis : Bool) : Bool :=
  titelNurGegenAnderenPartner && wohnbeduerfnis

/-- § 13 Abs 6 Satz 1 und 2: Ein vertraglicher Ausschluss der Aufhebungsklage ist nur schriftlich
    wirksam, und höchstens für drei Jahre (36 Monate), außer wenn einem Partner eine bloß dreijährige
    Bindung aus triftigen Gründen (etwa Alter) unzumutbar wäre. -/
def aufhebungsausschlussWirksam (schriftlich : Bool) (monate : Nat) (triftigerGrund : Bool) : Bool :=
  schriftlich && (monate ≤ 36 || triftigerGrund)

/-- Drei Jahre schriftlich gehen, vier Jahre nur mit triftigem Grund, mündlich nie. -/
theorem aufhebungsausschluss_beispiele :
    aufhebungsausschlussWirksam true 36 false = true ∧
    aufhebungsausschlussWirksam true 48 false = false ∧
    aufhebungsausschlussWirksam true 48 true = true ∧
    aufhebungsausschlussWirksam false 12 true = false := by decide

/-- Wie ein Partner in der Eigentümergemeinschaft stimmt. -/
inductive Abstimmung where
  | ja
  | nein
  | nichtAbgegeben
  deriving DecidableEq, Repr

/-- § 13 Abs 5: Das Stimmrecht steht den Partnern nur gemeinsam zu. Stimmen beide gleich, zählt es;
    stimmen sie verschieden, regelt das Gesetz nicht, was zählt: `none`. -/
def partnerStimme (a b : Abstimmung) : Option Abstimmung :=
  if a = b then some a else none

/-- Nur gleiche Stimmen ergeben eine Stimme; verschiedene ergeben keine Aussage. -/
theorem partner_stimmen_nur_gemeinsam :
    partnerStimme .ja .ja = some .ja ∧ partnerStimme .nein .nein = some .nein ∧
    partnerStimme .ja .nein = none ∧ partnerStimme .ja .nichtAbgegeben = none := by decide

/-- Eine gemeinsame Stimme hat nie ein anderes Ergebnis als die beider Partner. -/
theorem partnerstimme_ist_die_beider (a b c : Abstimmung) (h : partnerStimme a b = some c) :
    a = c ∧ b = c := by
  unfold partnerStimme at h
  split at h
  · rename_i hab; simp at h; subst h; exact ⟨rfl, hab.symm⟩
  · simp at h

/-! ## Tod eines Partners (§ 14) -/

/-- Wohin der Anteil des Verstorbenen kommt (§ 14 Abs 1 und 5). -/
inductive Wohin where
  /-- Abs 1 Z 1: Der Anteil geht von Gesetzes wegen auf den überlebenden Partner über. -/
  | ueberlebender
  /-- Abs 1 Z 2 und 3: Der Überlebende verzichtet; der gesamte Mindestanteil wird öffentlich
      feilgeboten (versteigert). -/
  | feilbietung
  /-- Abs 1 Z 2: Der Überlebende und die Erben (mit Zustimmung der Pflichtteilsberechtigten)
      vereinbaren, dass der Anteil einer anderen Person zukommt. -/
  | andere
  /-- Abs 5 Z 1: Der Anteil kommt dem durch eine Partnervereinbarung Begünstigten zu. Er erhält erst
      einen Anspruch auf Übereignung. -/
  | beguenstigter
  deriving DecidableEq, Repr

/-- Der Sachverhalt beim Tod eines Partners. -/
structure Todesfall where
  /-- Abs 5: Eine formgerechte Vereinbarung der Partner (vor einem Notar oder unter anwaltlicher
      Mitwirkung schriftlich) bestimmt, dass der Anteil einer anderen natürlichen Person zukommt. -/
  partnervereinbarung : Bool := false
  /-- Abs 5 Z 2: Der Begünstigte erlebt den Erbfall. -/
  beguenstigterErlebtErbfall : Bool := true
  /-- Abs 5 Z 1 und Z 2: Der Begünstigte verfolgt seinen Anspruch fristgerecht. -/
  beguenstigterFristgerecht : Bool := true
  /-- Abs 1 Z 2: Der Überlebende verzichtet innerhalb der Frist auf den Eigentumsübergang. -/
  verzichtet : Bool := false
  /-- Abs 1 Z 2: Der Überlebende schließt mit den Erben unter Zustimmung der Pflichtteilsberechtigten
      eine Vereinbarung, durch die der Anteil einer anderen Person zukommt. -/
  vereinbarungMitErben : Bool := false
  deriving DecidableEq, Repr

/-- Wohin kommt der Anteil? Eine Partnervereinbarung mit einem Begünstigten, der den Erbfall erlebt
    und fristgerecht handelt, geht vor (Abs 5); sonst gilt Abs 1: erst die Vereinbarung mit den Erben,
    dann der Verzicht, sonst der Übergang auf den Überlebenden. Letztwillige Verfügungen kommen nicht
    vor, denn „unter Ausschluss sonstigen Erwerbs von Todes wegen“ gilt die Regelung des § 14. -/
def anteilKommtZu (t : Todesfall) : Wohin :=
  if t.partnervereinbarung && t.beguenstigterErlebtErbfall && t.beguenstigterFristgerecht then .beguenstigter
  else if t.vereinbarungMitErben then .andere
  else if t.verzichtet then .feilbietung
  else .ueberlebender

/-- Ohne Vereinbarung und ohne Verzicht geht der Anteil auf den Überlebenden über. -/
theorem anteil_ohne_vereinbarung : anteilKommtZu {} = .ueberlebender := by decide

/-- Verzichtet der Überlebende und gibt es keine Vereinbarung, wird versteigert. -/
theorem verzicht_feilbietung : anteilKommtZu { verzichtet := true } = .feilbietung := by decide

/-- Alle vier Ausgänge sind erreichbar, auch der Rückfall nach Abs 5 Z 2, wenn der Begünstigte
    den Erbfall nicht erlebt. -/
theorem todesfall_ausgaenge :
    anteilKommtZu { vereinbarungMitErben := true } = .andere ∧
    anteilKommtZu { partnervereinbarung := true } = .beguenstigter ∧
    anteilKommtZu { partnervereinbarung := true, beguenstigterErlebtErbfall := false } = .ueberlebender ∧
    anteilKommtZu { partnervereinbarung := true, beguenstigterFristgerecht := false, verzichtet := true }
      = .feilbietung := by decide

/-- Die Verhältnisse des überlebenden Partners für den Übernahmspreis (§ 14 Abs 2 bis 4). -/
structure Verhaeltnisse where
  /-- Abs 3 Satz 1: Der Überlebende ist Pflichtteilsberechtigter des Verstorbenen. -/
  pflichtteilsberechtigt : Bool := false
  /-- Abs 3 Satz 1: Gegenstand war eine Wohnung, die dem Überlebenden zur Befriedigung seines dringenden
      Wohnbedürfnisses dient. -/
  wohnungMitWohnbeduerfnis : Bool := false
  /-- Abs 3 Satz 2: Es gibt noch einen anderen Pflichtteilsberechtigten. -/
  andererPflichtteilsberechtigter : Bool := false
  /-- Abs 3 Satz 3: Betrag in Cent, der zur Deckung der Verbindlichkeiten der Verlassenschaft fehlt
      (0, wenn sie nicht überschuldet wäre). -/
  fehlbetrag : Nat := 0
  /-- Abs 4: Die Zahlungspflicht ist durch letztwillige Verfügung oder Schenkung auf den Todesfall
      erlassen. -/
  erlassen : Bool := false
  deriving DecidableEq, Repr

/-- Der Übernahmspreis in Cent bei einem Verkehrswert des gesamten Mindestanteils `vw`:
    Abs 4: erlassen, null. Abs 3: Pflichtteilsberechtigter mit dringendem Wohnbedürfnis, dann ein
    Viertel des Verkehrswerts, wenn es einen weiteren Pflichtteilsberechtigten gibt, sonst der
    Fehlbetrag der Verlassenschaft, höchstens ein Viertel. Sonst Abs 2: die Hälfte. Die Division rundet
    ab (siehe „Nicht modelliert“). -/
def uebernahmspreis (vw : Nat) (v : Verhaeltnisse) : Nat :=
  if v.erlassen then 0
  else if v.pflichtteilsberechtigt && v.wohnungMitWohnbeduerfnis then
    (if v.andererPflichtteilsberechtigter then vw / 4 else min v.fehlbetrag (vw / 4))
  else vw / 2

/-- Der Übernahmspreis ist nie höher als die Hälfte des Verkehrswerts. -/
theorem uebernahmspreis_hoechstens_haelfte (vw : Nat) (v : Verhaeltnisse) :
    uebernahmspreis vw v ≤ vw / 2 := by
  unfold uebernahmspreis
  split
  · omega
  · split
    · split
      · omega
      · have := Nat.min_le_right v.fehlbetrag (vw / 4); omega
    · omega

/-- Ein Erlass nach Abs 4 macht den Übernahmspreis zu null. -/
theorem erlass_kostet_nichts (vw : Nat) (v : Verhaeltnisse) (h : v.erlassen = true) :
    uebernahmspreis vw v = 0 := by
  simp [uebernahmspreis, h]

set_option linter.unusedSimpArgs false in
/-- Die Begünstigung nach Abs 3 ist nie teurer: Gegenüber demselben Überlebenden ohne Wohnbedürfnis
    (`wohnungMitWohnbeduerfnis := false`) ist der Übernahmspreis mit Wohnbedürfnis nie höher. -/
theorem beguenstigung_nie_teurer (vw : Nat) (v : Verhaeltnisse) :
    uebernahmspreis vw { v with wohnungMitWohnbeduerfnis := true }
      ≤ uebernahmspreis vw { v with wohnungMitWohnbeduerfnis := false } := by
  cases hp : v.pflichtteilsberechtigt <;> cases he : v.erlassen <;>
    cases ha : v.andererPflichtteilsberechtigter <;>
    simp [uebernahmspreis, hp, he, ha] <;> omega

/-- Ein pflichtteilsberechtigter Überlebender mit dringendem Wohnbedürfnis. -/
def mitWohnbeduerfnis : Verhaeltnisse :=
  { pflichtteilsberechtigt := true, wohnungMitWohnbeduerfnis := true }

/-- Bei Verkehrswert 300 000 Euro (30 000 000 Cent): 150 000 Euro im Regelfall, 75 000 Euro für den
    pflichtteilsberechtigten Überlebenden mit dringendem Wohnbedürfnis, wenn es einen weiteren
    Pflichtteilsberechtigten gibt (zum Beispiel ein Kind), nichts ohne weitere Pflichtteilsberechtigte
    und ohne Überschuldung, 40 000 Euro bei einer Überschuldung von 40 000 Euro, höchstens aber 75 000
    Euro. -/
theorem uebernahmspreis_beispiele :
    uebernahmspreis 30000000 {} = 15000000 ∧
    uebernahmspreis 30000000 { mitWohnbeduerfnis with andererPflichtteilsberechtigter := true }
      = 7500000 ∧
    uebernahmspreis 30000000 mitWohnbeduerfnis = 0 ∧
    uebernahmspreis 30000000 { mitWohnbeduerfnis with fehlbetrag := 4000000 } = 4000000 ∧
    uebernahmspreis 30000000 { mitWohnbeduerfnis with fehlbetrag := 99000000 } = 7500000 ∧
    uebernahmspreis 30000000 { erlassen := true } = 0 := by decide

end AustrianLawLean.WEG.Partnerschaft
