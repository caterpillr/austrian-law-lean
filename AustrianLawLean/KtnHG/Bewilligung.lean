import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Heimgesetz (K-HG): Bewilligung, Versagung, Auflagenfrist und Entziehung (§ 16 Abs 2, 6, 7, 7a, 8 und 10 K-HG)

Fassung: RIS, Landesrecht Kärnten, Gesamte Rechtsvorschrift für Kärntner Heimgesetz – K-HG, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `10000206`, StF LGBl Nr 7/1996. Dokumentnummern: § 16 `LKT40019531`, § 18 `LKT40017110`, § 22 `LKT12003949`, Anlage 1 `LKT40019530`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 16 Abs 1 K-HG:** „Einrichtungen nach § 1 Abs. 1 bedürfen zum Betrieb einer Bewilligung der Landesregierung.“
* **§ 16 Abs 2 K-HG (Hauptsatz):** „Die Bewilligung zum Betrieb ist - soweit Abs. 2a nicht anderes bestimmt - auf Antrag des Rechtsträgers der Einrichtung zu erteilen, wenn, abgestellt auf die jeweils besonderen Erfordernisse und Anforderungen der einzelnen Einrichtungen, im Hinblick auf ihre Aufgaben und den zu betreuenden Personenkreis,“ (die Merkmale a bis g folgen).
* **§ 16 Abs 6 Satz 3 K-HG:** „Zur Erfüllung der Auflagen ist dem Antragsteller eine nach Art und Umfang des Programms angemessene Frist - höchstens jedoch eine Frist von zwei Jahren - einzuräumen.“
* **§ 16 Abs 6 Satz 4 K-HG:** „In begründeten Fällen darf die Frist auf Antrag des Trägers vor ihrem Ablauf um höchstens zwei Jahre verlängert werden.“
* **§ 16 Abs 7 K-HG:** „Sind die Voraussetzungen für die Erteilung der Bewilligung nicht gegeben und können sie durch Auflagen nach Abs. 6 auch nicht hergestellt werden, ist die Bewilligung zu versagen.“
* **§ 16 Abs 7a K-HG (Übernahme):** „… dass zur Erfüllung allfälliger Auflagen nach Abs. 6 dem Antragsteller eine nach Art und Umfang des Programms angemessene Frist – höchstens jedoch eine Frist von fünf Jahren – einzuräumen ist“.
* **§ 16 Abs 8 lit a K-HG:** „Die Landesregierung hat die Bewilligung mit Bescheid zu entziehen, wenn a) der Betrieb durch drei Jahre geruht hat;“
* **§ 16 Abs 10 K-HG:** „Die Voraussetzungen nach Abs. 2 lit. c oder e oder Abs. 2a letzter Satz sind dann nicht erfüllt, wenn die Bestimmungen dieses Gesetzes oder der hiezu erlassenen Verordnungen oder der Bewilligung mehr als zweimal nicht eingehalten oder mehr als zweimal die Verpflichtungserklärungen nach Abs. 2 lit. f verletzt worden sind oder wenn nach § 13 Abs. 1 bis 6 GewO 1994, ein Ausschluss von der Ausübung eines Gewerbes gegeben wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Jahresfristen (drei Jahre Ruhen, zwei bzw. fünf Jahre Höchstfrist) rechnet das Modell mit `Datum.plusJahre` (29. Februar nach
    der Klemmregel). Die Eingabe ist der Ruhebeginn; Unterbrechungen des Ruhens sind nicht erfasst (Nicht modelliert).
(2) Der Text nennt für die Verlängerung nach Abs 6 Satz 4 keine Höchstzahl. Das Modell prüft jede Verlängerung für sich; eine
    Gesamtdauer rechnet es nicht (Wortlautfrage, kein Rechtssatz).
(3) Abs 10 sagt, wann die Voraussetzungen nach lit c oder e nicht erfüllt sind, nicht, wann sie erfüllt sind. Die Verlässlichkeit
    ist aus den Tatsachen deshalb nie `ja`; die Gründe nehmen aber dem eingegebenen Merkmal das Ja (`mitAbs10`).
(4) Die Wertungen der Merkmale (angemessen, erforderlich, geeignet, verlässlich, begründeter Fall) und ob die Einrichtung ein
    Kleinheim nach Abs 2a ist (`KtnHG/Anwendungsbereich`), sind Eingaben. Für ein Kleinheim sagt `erteilung` nichts (`offen`).
(5) „vor ihrem Ablauf“ (Abs 6 Satz 4) kann zum Antrag oder zur Verlängerung selbst gehören. Wird vor Ablauf beantragt und erst
    danach verlängert, ist die Antwort deshalb offen.
(6) Das Übergangsrecht wird nicht gerechnet. Nach § 22 Abs 2 K-HG gelten Einrichtungen mit Bewilligung nach dem
    Sozialhilfegesetz 1981 als bewilligt, wenn binnen einem Jahr die Verpflichtungserklärung abgegeben wird (sonst erlischt die
    Bewilligung); nach Abs 3 ist ohne solche Bewilligung binnen sechs Monaten darum anzusuchen. Die Anlage 1 lässt frühere
    Einrichtungen nach § 18a Abs 1 lit a als bewilligt nach § 16 Abs 2a gelten, solche nach lit b noch längstens fünf Jahre weiter,
    und setzt Fristen für Sicherheitskonzept (1. Juli 2023) und Qualitätsmaßnahmen (31. Dezember 2024). Ob eine Einrichtung danach
    bereits bewilligt ist, fragen die Funktionen nicht.

## Rechtsprechung

Abgefragt im RIS (Stichwort ‚Heimgesetz‘, Stand 21. Dezember 2026). Einschlägig: LVwG Kärnten, KLVwG-2363/14/2018 vom 4. Februar 2019, ECLI:AT:LVWGKA:2019:KLVwG.2363.14.2018: eine Straf- und Bewilligungsfrage ohne Bewilligung nach § 16 Abs 1 K-HG. Die Entscheidung bestätigt den Wortlaut und ist eine Quelle, kein Rechtssatz; sie zitiert § 16 Abs 2a in einer älteren Fassung (sechs Personen). Zu § 16 Abs 6 bis 10 K-HG gibt es in dieser Abfrage keine Entscheidung.

## Befunde

* **Mehr als zweimal (`verlaesslich_grenze`, `erteilung_verstoesse_nein`):** Der dritte Verstoß schließt die Erteilungspflicht nach Abs 2
  aus, auch wenn die übrigen Merkmale offen oder erfüllt sind.
* **Versagungspflicht nach Abs 7 nur, wenn Auflagen nicht helfen (`versagung_nur_ohne_behebung`):** Die Behebbarkeit ist Eingabe.
* **Auflagenfrist: höchstens zwei Jahre, bei Übernahme fünf (`auflagenfrist_grenzen`).**
* **Verlängerung der Auflagenfrist (`ktn_auflagen_verlaengerung_grenze`):** Jede Verlängerung ist für sich geprüft; zur Zahl der
  Verlängerungen sagt der Text nichts (Wortlautfrage, Annahme 2).
* **Entziehung (`ruhe_drei_jahre`, `entzug_durch_gruende`):** Die Gründe des Abs 8 lit a bis e; lit d ist eine Wertung. Fehlt nur die Personalzahl nach lit c, erlaubt Abs 9 eine
  Einschränkung statt der Entziehung; dann bleibt die Pflicht aus lit d offen.

## Nicht modelliert

Die Merkmale des § 16 Abs 2 lit a bis g im Einzelnen (Eingaben, nicht ausgelegt), die Unterbrechungen des Ruhens nach Abs 8 lit a, der Antrag des Rechtsträgers (Abs 2, als gestellt vorausgesetzt), die Erteilung für Kleinheime nach Abs 2a, das Verbot der Wesensänderung durch Auflagen (Abs 6 Satz 2), die Antragsangaben nach Abs 3 und 4, die Information der Standortgemeinde (Abs 5), das Übergangsrecht (§ 22 Abs 2 und 3, Anlage 1, Annahme 6), die Einschränkung auf eine Höchstzahl (Abs 9), die Verständigung der Strafbehörde (Abs 9a), das Absehen von Verpflichtungen (Abs 11) und das Verfahren nach der Verwaltungsvorschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 Abs 2, 6, 7, 7a, 8 und 10 K-HG (Landesrecht Kärnten) | `verlaesslich_grenze`, `verlaesslichkeit_nie_ja`, `abs10_auf_beide_merkmale`, `erteilung_verstoesse_nein`, `erteilung_personal_nein`, `erteilung_offen`, `erteilung_monoton`, `versagung_nur_ohne_behebung`, `auflagenfrist_grenzen`, `ktn_auflagen_verlaengerung_grenze`, `ruhe_drei_jahre`, `entzug_durch_gruende`

namespace AustrianLawLean.KtnHG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool und_mono Verfeinert)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## Verlässlichkeit (§ 16 Abs 10) -/

/-- Die Tatsachen, die § 16 Abs 10 für die Verlässlichkeit nennt. Keine Voreinstellung: jede Angabe ist Eingabe. -/
structure Verstoesse where
  /-- Zahl der Male, dass die Bestimmungen oder die Bewilligung nicht eingehalten wurden. -/
  nichtEingehalten : Nat
  /-- Zahl der Verletzungen der Verpflichtungserklärung nach Abs 2 lit f. -/
  verpflichtungVerletzt : Nat
  /-- Ausschluss von der Ausübung eines Gewerbes nach § 13 Abs 1 bis 6 GewO 1994 (Rechtsfrage, Wertung; `offen` möglich). -/
  gewerbeAusschluss : Wertung

/-- § 16 Abs 10: „nicht erfüllt“ (`nein`), wenn mehr als zweimal gegen die Bestimmungen verstoßen wurde, mehr als zweimal die
    Verpflichtungserklärung verletzt wurde oder ein Gewerbeausschluss besteht. Sonst sagt der Text nichts über das Merkmal, also `offen`. -/
def verlaesslichkeit (v : Verstoesse) : Wertung :=
  if 2 < v.nichtEingehalten ∨ 2 < v.verpflichtungVerletzt ∨ v.gewerbeAusschluss = .ja then .nein else .offen

/-- **Grenze:** Zwei Verstöße sind noch nicht schädlich, der dritte schon (mehr als zweimal). -/
theorem verlaesslich_grenze :
    verlaesslichkeit ⟨2, 0, .nein⟩ = .offen ∧ verlaesslichkeit ⟨3, 0, .nein⟩ = .nein ∧
      verlaesslichkeit ⟨0, 3, .offen⟩ = .nein ∧ verlaesslichkeit ⟨0, 0, .ja⟩ = .nein ∧
      verlaesslichkeit ⟨0, 0, .offen⟩ = .offen ∧ verlaesslichkeit ⟨0, 2, .nein⟩ = .offen := by
  decide

/-- **Schweigen ist nicht Ja:** Die Verlässlichkeit ist nie „erfüllt“ allein aus den genannten Tatsachen. -/
theorem verlaesslichkeit_nie_ja (v : Verstoesse) : verlaesslichkeit v ≠ .ja := by
  unfold verlaesslichkeit
  split <;> simp

/-! ## Die Merkmale der Erteilung (§ 16 Abs 2 lit a bis g) -/

/-- Die sieben Merkmale des § 16 Abs 2 lit a bis g, je eine Wertung (keine Sammelwertung, Annahme 4). Keine Voreinstellung. -/
structure Merkmale where
  /-- lit a: Lage, Raumangebot und Ausstattung entsprechen den Interessen und Bedürfnissen der Bewohner und der Hygiene. -/
  lageRaumAusstattung : Wertung
  /-- lit b: eine geeignete Beschäftigungs- und Arbeitstherapie und das Gemeinschaftsleben fördernde Einrichtungen sind vorgesorgt. -/
  beschaeftigung : Wertung
  /-- lit c: das erforderliche und geeignete Personal einschließlich eines geeigneten, verlässlichen Leiters sowie einer verlässlichen,
      für die Leitung des Pflegedienstes geeigneten Person steht zur Verfügung (§ 7). -/
  personal : Wertung
  /-- lit d: die Betriebsrichtlinien und die Maßnahmen zur Qualität entsprechen dem Gesetz und den Verordnungen. -/
  betriebsrichtlinien : Wertung
  /-- lit e: der Träger besitzt die für den Betrieb erforderliche Verlässlichkeit (Abs 10). -/
  traegerVerlaesslich : Wertung
  /-- lit f: die Verpflichtungserklärung nach lit f ist abgegeben. -/
  verpflichtungserklaerung : Wertung
  /-- lit g: die Einrichtung erfüllt die baurechtlichen sowie die gefahren- und feuerpolizeilichen Vorgaben. -/
  baurecht : Wertung

/-- § 16 Abs 10: Liegt keiner der Gründe vor, `ja`; liegt einer vor, `nein`; hängt es am Gewerbeausschluss, `offen`. -/
def keinGrundAbs10 (v : Verstoesse) : Wertung :=
  und (ofBool (decide (v.nichtEingehalten ≤ 2 ∧ v.verpflichtungVerletzt ≤ 2))) (nicht v.gewerbeAusschluss)

/-- § 16 Abs 10 auf die Merkmale lit c (verlässlicher Leiter und verlässliche Person für die Leitung des Pflegedienstes) und lit e (verlässlicher Träger) angewandt (Annahme 3). -/
def mitAbs10 (v : Verstoesse) (m : Merkmale) : Merkmale :=
  { m with personal := und m.personal (keinGrundAbs10 v), traegerVerlaesslich := und m.traegerVerlaesslich (keinGrundAbs10 v) }

/-- **Abs 10 trifft lit c und lit e:** Ein Grund nimmt beiden Merkmalen das Ja, ein nicht erfülltes Merkmal bleibt nicht erfüllt, und
    hängt es am Gewerbeausschluss, ist es offen. -/
theorem abs10_auf_beide_merkmale :
    (mitAbs10 ⟨3, 0, .nein⟩ ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩).personal = .nein ∧
      (mitAbs10 ⟨3, 0, .nein⟩ ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩).traegerVerlaesslich = .nein ∧
      (mitAbs10 ⟨0, 0, .nein⟩ ⟨.ja, .ja, .nein, .ja, .nein, .ja, .ja⟩).personal = .nein ∧
      (mitAbs10 ⟨0, 0, .nein⟩ ⟨.ja, .ja, .nein, .ja, .nein, .ja, .ja⟩).traegerVerlaesslich = .nein ∧
      (mitAbs10 ⟨0, 0, .offen⟩ ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩).traegerVerlaesslich = .offen := by
  decide

/-- § 16 Abs 2 Hauptsatz: Die Bewilligung ist zu erteilen, wenn alle Merkmale erfüllt sind (`nein` heißt nur, dass aus Abs 2 allein,
    ohne Auflagen, keine Erteilungspflicht folgt. Ob mit Auflagen nach Abs 6 zu bewilligen ist, prüft das nicht, und eine Bewilligung
    ist damit nicht ausgeschlossen; Abs 7 regelt die Versagung). Kleene-„und“: ein `nein` entscheidet,
    sonst ist das Ergebnis `offen`, wenn ein Merkmal offen ist. -/
def merkmaleErfuellt (m : Merkmale) : Wertung :=
  und m.lageRaumAusstattung (und m.beschaeftigung (und m.personal
    (und m.betriebsrichtlinien (und m.traegerVerlaesslich (und m.verpflichtungserklaerung m.baurecht)))))

/-- § 16 Abs 2 gilt „soweit Abs. 2a nicht anderes bestimmt“: Nur wenn feststeht, dass kein Kleinheim vorliegt, entscheiden die
    Merkmale; sonst sagt das Modell nichts (`offen`, Annahme 4). -/
def erteilung (kleinheim : Wertung) (m : Merkmale) : Wertung :=
  match kleinheim with
  | .nein => merkmaleErfuellt m
  | .ja => .offen
  | .offen => .offen

/-- **Feststehend schlägt offen (Merkmal Personal, lit c):** Steht es fest als nicht erfüllt, ist die Erteilung `nein`, auch wenn die
    übrigen offen sind. -/
theorem erteilung_personal_nein (m : Merkmale) (h : m.personal = .nein) :
    erteilung .nein m = .nein := by
  show merkmaleErfuellt m = .nein
  unfold merkmaleErfuellt
  rw [h]
  cases m.lageRaumAusstattung <;> cases m.beschaeftigung <;>
    cases m.betriebsrichtlinien <;> cases m.traegerVerlaesslich <;>
    cases m.verpflichtungserklaerung <;> cases m.baurecht <;> rfl

/-- **Mehr als zweimal nicht eingehalten:** Dann folgt aus Abs 2 keine Erteilungspflicht, gleich was eingegeben ist. -/
theorem erteilung_verstoesse_nein (v : Verstoesse) (m : Merkmale) (h : 2 < v.nichtEingehalten) :
    erteilung .nein (mitAbs10 v m) = .nein := by
  apply erteilung_personal_nein
  have hk : keinGrundAbs10 v = .nein := by
    have hn : ¬ (v.nichtEingehalten ≤ 2 ∧ v.verpflichtungVerletzt ≤ 2) := by omega
    unfold keinGrundAbs10
    rw [decide_eq_false hn]
    cases v.gewerbeAusschluss <;> rfl
  show und m.personal (keinGrundAbs10 v) = .nein
  rw [hk]
  cases m.personal <;> rfl

example : erteilung .nein (mitAbs10 ⟨3, 0, .nein⟩ ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩) = .nein ∧
    erteilung .nein (mitAbs10 ⟨2, 2, .nein⟩ ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩) = .ja ∧
    erteilung .nein (mitAbs10 ⟨0, 0, .offen⟩ ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩) = .offen := by
  decide

/-- **Offen bleibt offen:** Ein offenes Merkmal hält die Erteilung offen, ein nicht erfülltes entscheidet; für ein Kleinheim sagt
    Abs 2 nichts. -/
theorem erteilung_offen :
    erteilung .nein ⟨.ja, .ja, .ja, .ja, .ja, .ja, .offen⟩ = .offen ∧
      erteilung .nein ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩ = .ja ∧
      erteilung .nein ⟨.ja, .nein, .offen, .ja, .ja, .ja, .ja⟩ = .nein ∧
      erteilung .ja ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩ = .offen := by
  decide

/-- **Monotonie:** Entscheidet man Merkmale, verfeinert sich die Erteilung nur. -/
theorem erteilung_monoton (k k' : Wertung) (m m' : Merkmale) (h0 : Verfeinert k k')
    (h1 : Verfeinert m.lageRaumAusstattung m'.lageRaumAusstattung) (h2 : Verfeinert m.beschaeftigung m'.beschaeftigung)
    (h3 : Verfeinert m.personal m'.personal) (h4 : Verfeinert m.betriebsrichtlinien m'.betriebsrichtlinien)
    (h5 : Verfeinert m.traegerVerlaesslich m'.traegerVerlaesslich) (h6 : Verfeinert m.verpflichtungserklaerung m'.verpflichtungserklaerung)
    (h7 : Verfeinert m.baurecht m'.baurecht) :
    Verfeinert (erteilung k m) (erteilung k' m') := by
  have hm : Verfeinert (merkmaleErfuellt m) (merkmaleErfuellt m') :=
    und_mono h1 (und_mono h2 (und_mono h3 (und_mono h4 (und_mono h5 (und_mono h6 h7)))))
  rcases h0 with h0 | h0
  · subst h0; exact Or.inl rfl
  · subst h0
    cases k
    · exact Or.inr rfl
    · exact hm
    · exact Or.inl rfl

/-! ## Versagung und Auflagen (§ 16 Abs 6 und 7) -/

/-- § 16 Abs 7: Pflicht zur Versagung, wenn die Voraussetzungen nicht gegeben sind und durch Auflagen nach Abs 6 nicht hergestellt
    werden können. `nein` heißt nur: keine Versagungspflicht nach Abs 7. -/
def versagung (erfuellt behebbar : Wertung) : Wertung :=
  und (nicht erfuellt) (nicht behebbar)

/-- Sind die Voraussetzungen erfüllt, besteht keine Versagungspflicht. -/
theorem versagung_bei_erfuellt (b : Wertung) : versagung .ja b = .nein := by
  cases b <;> rfl

/-- **Nur ohne Behebung:** Eine Versagungspflicht steht nur fest, wenn feststeht, dass Auflagen die Voraussetzungen nicht herstellen. -/
theorem versagung_nur_ohne_behebung (e b : Wertung) (h : versagung e b = .ja) : b = .nein := by
  cases e <;> cases b <;> first | rfl | cases h

example : versagung .nein .nein = .ja ∧ versagung .nein .ja = .nein ∧ versagung .nein .offen = .offen := by decide

/-- Höchstdauer einer Auflagenfrist in Jahren: zwei (Abs 6 Satz 3), für eine Übernahme fünf (Abs 7a). -/
def auflagenfristHoechstJahre (uebernahme : Bool) : Nat :=
  if uebernahme then 5 else 2

/-- Bleibt eine Auflagenfrist von `beginn` bis `ende` innerhalb der Höchstfrist? Ob sie auch angemessen ist, prüft das nicht. -/
def auflagenfristInHoechstgrenze (uebernahme : Bool) (beginn ende : Datum) : Bool :=
  decide (ende.toTag ≤ (beginn.plusJahre (auflagenfristHoechstJahre uebernahme)).toTag)

/-- **Grenzen der Auflagenfrist:** Zwei Jahre ja, ein Tag mehr nein; bei Übernahme fünf Jahre. -/
theorem auflagenfrist_grenzen :
    auflagenfristInHoechstgrenze false ⟨2026, 3, 2⟩ ⟨2028, 3, 2⟩ = true ∧
      auflagenfristInHoechstgrenze false ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ = false ∧
      auflagenfristInHoechstgrenze true ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ = true ∧
      auflagenfristInHoechstgrenze true ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩ = false := by
  decide +kernel

/-- § 16 Abs 6 Satz 4: „In begründeten Fällen darf die Frist auf Antrag des Trägers vor ihrem Ablauf um höchstens zwei Jahre verlängert
    werden.“ `begruendet`: Wertung; `antrag`: Tag des Antrags; `bescheid`: Tag der Verlängerung; `alt`: letzter Tag der bisherigen Frist;
    `neu`: letzter Tag der verlängerten. Verlängert ist die Frist nur, wenn `neu` nach `alt` liegt. Ob „vor ihrem Ablauf“ den Antrag oder
    die Verlängerung meint (Annahme 5) und ob ein Ablauf an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG), sagt der
    Text nicht: In beiden Fällen ist die Antwort offen, wo es darauf ankommt. `ja` heißt: Die Behörde darf, nicht: sie muss. -/
def verlaengerungZulaessig (begruendet : Wertung) (antrag bescheid alt neu : Datum) : Wertung :=
  let vorAblauf : Wertung :=
    if antrag.toTag ≤ alt.toTag ∧ bescheid.toTag ≤ alt.toTag then .ja
    else if antrag.toTag ≤ (fristendeAvg33 alt).toTag then .offen else .nein
  und vorAblauf
    (und (ofBool (decide (antrag.toTag ≤ bescheid.toTag ∧ alt.toTag < neu.toTag ∧ neu.toTag ≤ (alt.plusJahre 2).toTag))) begruendet)

/-- **Grenze der Verlängerung:** Am letzten Tag beantragt und gewährt um zwei Jahre: zulässig, wenn der Fall begründet ist. Nach dem
    Ablauf beantragt, um einen Tag länger oder verkürzt: nein. Vor Ablauf beantragt und danach gewährt: offen. -/
theorem ktn_auflagen_verlaengerung_grenze :
    verlaengerungZulaessig .ja ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 2⟩ = .ja ∧
      verlaengerungZulaessig .ja ⟨2028, 3, 3⟩ ⟨2028, 3, 3⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 2⟩ = .nein ∧
      verlaengerungZulaessig .ja ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 3⟩ = .nein ∧
      verlaengerungZulaessig .ja ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2027, 3, 2⟩ = .nein ∧
      verlaengerungZulaessig .ja ⟨2028, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ = .nein ∧
      verlaengerungZulaessig .offen ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 2⟩ = .offen ∧
      verlaengerungZulaessig .ja ⟨2028, 3, 1⟩ ⟨2028, 6, 1⟩ ⟨2028, 3, 2⟩ ⟨2030, 3, 2⟩ = .offen ∧
      verlaengerungZulaessig .ja ⟨2028, 3, 6⟩ ⟨2028, 3, 6⟩ ⟨2028, 3, 4⟩ ⟨2030, 3, 4⟩ = .offen := by
  decide +kernel

/-! ## Entziehung (§ 16 Abs 8) -/

/-- § 16 Abs 8 lit a: Der Betrieb hat „durch drei Jahre geruht“, wenn der Ruhebeginn, um drei Jahre verlängert (Annahme 1), nicht nach
    dem heutigen Tag liegt. -/
def ruheDreiJahre (ruheBeginn heute : Datum) : Bool :=
  (ruheBeginn.plusJahre 3).toTag ≤ heute.toTag

/-- **Beispiel:** Ruhen seit dem 1. Februar 2024 ist am 1. Februar 2027 erreicht, am 31. Jänner 2027 noch nicht. -/
theorem ruhe_drei_jahre :
    ruheDreiJahre ⟨2024, 2, 1⟩ ⟨2027, 2, 1⟩ = true ∧ ruheDreiJahre ⟨2024, 2, 1⟩ ⟨2027, 1, 31⟩ = false := by
  decide

/-- § 16 Abs 8: Pflicht zur Entziehung nach lit a (Ruhen), b (nicht selbst weiterbetrieben), c (nicht weiter betrieben), d
    (Voraussetzungen nach Abs 2 lit c oder e oder Abs 2a letzter Satz nicht mehr erfüllt, Wertung) oder e (Auflagen nicht fristgerecht
    erfüllt). Betrifft lit d nur die
    Personalzahl nach lit c (`nurPersonalzahl`), erlaubt Abs 9 stattdessen eine Einschränkung: die Pflicht ist dann offen. -/
def entzug (ruheDrei nichtSelbstGefuehrt nichtWeiterBetrieben : Bool) (voraussetzungenWeggefallen : Wertung)
    (nurPersonalzahl auflagenVersaeumt : Bool) : Wertung :=
  oder (ofBool (ruheDrei || nichtSelbstGefuehrt || nichtWeiterBetrieben || auflagenVersaeumt)) (und voraussetzungenWeggefallen (if nurPersonalzahl then .offen else .ja))

/-- **Gründe:** Ohne jeden Grund keine Pflicht; eine versäumte Auflagenfrist allein genügt; lit d kann offen sein. -/
theorem entzug_durch_gruende :
    entzug false false false .nein false false = .nein ∧ entzug false false false .nein false true = .ja ∧
      entzug false false false .offen false false = .offen ∧ entzug true false false .offen false false = .ja ∧
      entzug false true false .nein false false = .ja ∧ entzug false false true .nein false false = .ja ∧
      entzug false false false .ja false false = .ja ∧ entzug false false false .ja true false = .offen := by
  decide

/-- § 16 Abs 10 liefert lit d: Nach dem dritten Verstoß sind die Voraussetzungen weggefallen. -/
example : entzug false false false (nicht (keinGrundAbs10 ⟨3, 0, .nein⟩)) false false = .ja := by decide

end AustrianLawLean.KtnHG.Bewilligung
