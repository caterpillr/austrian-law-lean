import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Heimgesetz (K-HG): Bewilligung, Versagung, Auflagenfrist und Entziehung (§ 16 Abs 2, 6, 7, 7a, 8 und 10 K-HG)

Fassung: RIS, Landesrecht Kärnten, Gesamte Rechtsvorschrift für Kärntner Heimgesetz – K-HG, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `10000206`, StF LGBl Nr 7/1996. Dokumentnummern: § 16 `LKT40019531`, § 18 `LKT40017110`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 16 Abs 1 K-HG:** „Einrichtungen nach § 1 Abs. 1 bedürfen zum Betrieb einer Bewilligung der Landesregierung.“
* **§ 16 Abs 2 K-HG (Hauptsatz):** „Die Bewilligung zum Betrieb ist - soweit Abs. 2a nicht anderes bestimmt - auf Antrag des Rechtsträgers der Einrichtung zu erteilen, wenn, abgestellt auf die jeweils besonderen Erfordernisse und Anforderungen der einzelnen Einrichtungen, im Hinblick auf ihre Aufgaben und den zu betreuenden Personenkreis,“ (die Merkmale a bis g folgen).
* **§ 16 Abs 6 Satz 3 K-HG:** „Zur Erfüllung der Auflagen ist dem Antragsteller eine nach Art und Umfang des Programms angemessene Frist - höchstens jedoch eine Frist von zwei Jahren - einzuräumen.“
* **§ 16 Abs 6 Satz 4 K-HG:** „In begründeten Fällen darf die Frist auf Antrag des Trägers vor ihrem Ablauf um höchstens zwei Jahre verlängert werden.“
* **§ 16 Abs 7 K-HG:** „Sind die Voraussetzungen für die Erteilung der Bewilligung nicht gegeben und können sie durch Auflagen nach Abs. 6 auch nicht hergestellt werden, ist die Bewilligung zu versagen.“
* **§ 16 Abs 7a K-HG (Übernahme):** „… dass zur Erfüllung allfälliger Auflagen nach Abs. 6 dem Antragsteller eine nach Art und Umfang des Programms angemessene Frist – höchstens jedoch eine Frist von fünf Jahren – einzuräumen ist“.
* **§ 16 Abs 8 lit a K-HG:** „Die Landesregierung hat die Bewilligung mit Bescheid zu entziehen, wenn der Betrieb durch drei Jahre geruht hat;“
* **§ 16 Abs 10 K-HG:** „Die Voraussetzungen nach Abs. 2 lit. c oder e oder Abs. 2a letzter Satz sind dann nicht erfüllt, wenn die Bestimmungen dieses Gesetzes oder der hiezu erlassenen Verordnungen oder der Bewilligung mehr als zweimal nicht eingehalten oder mehr als zweimal die Verpflichtungserklärungen nach Abs. 2 lit. f verletzt worden sind oder wenn nach § 13 Abs. 1 bis 6 GewO 1994, ein Ausschluss von der Ausübung eines Gewerbes gegeben wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Dauer „drei Jahre“ rechnet das Modell mit `Datum.plusJahre` (Monatsende und 29. Februar nach der Klemmregel des
    `Datum.plusMonate`). Die Eingabe ist der Ruhebeginn; Unterbrechungen des Ruhens sind nicht erfasst (Nicht modelliert).
(2) Der Text nennt für die Verlängerung nach Abs 6 Satz 4 keine Höchstzahl. Das Modell prüft jede Verlängerung für sich
    (höchstens zwei Jahre); eine Gesamtdauer rechnet es nicht (Wortlautfrage, kein Rechtssatz).
(3) Der Text sagt, wann die Verlässlichkeit nicht erfüllt ist (Abs 10), nicht, wann sie erfüllt ist. Ohne einen der drei
    Gründe ist das Ergebnis `offen`, nie `ja`: Schweigen ist nicht Zustimmung.
(4) Die Wertungen der Merkmale (angemessen, erforderlich, geeignet, verlässlich, begründeter Fall) sind Eingaben. Das Modell entscheidet sie nicht; geprüft werden nur die Höchstgrenzen.

## Rechtsprechung

Abgefragt im RIS (Stichwort „Heimgesetz“, Stand 21. Dezember 2026). Einschlägig: LVwG Kärnten, KLVwG-2363/14/2018 vom 4. Februar 2019, ECLI:AT:LVWGKA:2019:KLVwG.2363.14.2018: eine Straf- und Bewilligungsfrage ohne Bewilligung nach § 16 Abs 1 K-HG. Die Entscheidung bestätigt den Wortlaut und ist eine Quelle, kein Rechtssatz; sie zitiert § 16 Abs 2a in einer älteren Fassung (sechs Personen). Zu § 16 Abs 6 bis 10 K-HG gibt es in dieser Abfrage keine Entscheidung.

## Befunde

* **Verlässlichkeit nie „erfüllt“ aus Tatsachen (`verlaesslichkeit_nie_ja`):** § 16 Abs 10 nennt nur die Gründe, die sie verneinen (`verlaesslich_grenze`: mehr als zwei Verstöße). Ohne einen solchen Grund bleibt das Ergebnis offen.
* **Versagung nur, wenn Auflagen nicht helfen (`versagung_nur_ohne_behebung`):** Die Behebbarkeit ist Eingabe.
* **Auflagenfrist: zwei Jahre im Grundfall, fünf Jahre bei Übernahme (`auflagenfrist_grenzen`).**
* **Wortlautfrage zur Zahl der Verlängerungen (`verlaengerung_grenze`, Annahme 2):** Ob mehrere Verlängerungen zulässig sind, sagt der Text nicht. Das Modell prüft jede Verlängerung für sich; eine Gesamtdauer rechnet es nicht.
* **Entziehung nach drei Jahren Ruhen (`ruhe_drei_jahre`, `entzug_durch_gruende`):** Die Pflicht gilt, wenn einer der vier modellierten Gründe vorliegt. Die Gründe sind Eingaben.

## Nicht modelliert

Die Merkmale des § 16 Abs 2 lit a bis g im Einzelnen (Eingaben, nicht ausgelegt), die Unterbrechungen des Ruhens nach Abs 8 lit a, die Vorbehalte „soweit Abs. 2a nicht anderes bestimmt“ und „auf Antrag des Rechtsträgers“ (die Kleinheime des Abs 2a sind nicht in `erteilung` gerechnet), die Antragsangaben nach Abs 3 und 4, die Information der Standortgemeinde (Abs 5), die Einschränkung auf eine Höchstzahl (Abs 9), die Voraussetzung nach Abs 8 lit d (Wertung nach Abs 2 lit c oder e), und das Verfahren nach der Verwaltungsvorschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 Abs 2, 6, 7, 7a, 8 und 10 K-HG (Landesrecht Kärnten) | `verlaesslich_grenze`, `verlaesslichkeit_nie_ja`, `erteilung_personal_nein`, `erteilung_offen`, `erteilung_monoton`, `versagung_nur_ohne_behebung`, `auflagenfrist_grenzen`, `verlaengerung_grenze`, `ruhe_drei_jahre`, `entzug_durch_gruende`

namespace AustrianLawLean.KtnHG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht und_mono Verfeinert)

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
      verlaesslichkeit ⟨0, 0, .offen⟩ = .offen := by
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
  /-- lit c: das erforderliche und geeignete Personal einschließlich einer geeigneten, verlässlichen Leitung steht zur Verfügung (§ 7). -/
  personal : Wertung
  /-- lit d: die Betriebsrichtlinien und die Maßnahmen zur Qualität entsprechen dem Gesetz und den Verordnungen. -/
  betriebsrichtlinien : Wertung
  /-- lit e: der Träger besitzt die für den Betrieb erforderliche Verlässlichkeit (Abs 10). -/
  traegerVerlaesslich : Wertung
  /-- lit f: die Verpflichtungserklärung nach lit f ist abgegeben. -/
  verpflichtungserklaerung : Wertung
  /-- lit g: die Einrichtung erfüllt die baurechtlichen sowie die gefahren- und feuerpolizeilichen Vorgaben. -/
  baurecht : Wertung

/-- § 16 Abs 2 Hauptsatz: Die Bewilligung ist zu erteilen, wenn alle Merkmale erfüllt sind (hinreichende Bedingung: `nein` heißt, dass
    die Erteilungspflicht nicht besteht, nicht, dass eine Bewilligung ausgeschlossen ist; Abs 7 regelt die Versagung). Kleene-„und“: ein `nein` entscheidet,
    sonst ist das Ergebnis `offen`, wenn ein Merkmal offen ist. -/
def erteilung (m : Merkmale) : Wertung :=
  und m.lageRaumAusstattung (und m.beschaeftigung (und m.personal
    (und m.betriebsrichtlinien (und m.traegerVerlaesslich (und m.verpflichtungserklaerung m.baurecht)))))

/-- **Feststehend schlägt offen (für das Merkmal Personal, lit c):** Steht dieses Merkmal fest als nicht erfüllt, ist die Erteilung `nein`, auch wenn die übrigen offen sind. Für die übrigen sechs Merkmale ist der Satz hier nicht einzeln bewiesen. -/
theorem erteilung_personal_nein (m : Merkmale) (h : m.personal = .nein) :
    erteilung m = .nein := by
  unfold erteilung
  rw [h]
  cases m.lageRaumAusstattung <;> cases m.beschaeftigung <;>
    cases m.betriebsrichtlinien <;> cases m.traegerVerlaesslich <;>
    cases m.verpflichtungserklaerung <;> cases m.baurecht <;> rfl

/-- **Offen bleibt offen:** Sind alle Merkmale erfüllt bis auf eines, das offen ist, bleibt die Erteilung offen. -/
theorem erteilung_offen :
    erteilung ⟨.ja, .ja, .ja, .ja, .ja, .ja, .offen⟩ = .offen ∧
      erteilung ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩ = .ja ∧
      erteilung ⟨.ja, .nein, .offen, .ja, .ja, .ja, .ja⟩ = .nein := by
  decide

/-- **Monotonie:** Entscheidet man Merkmale, verfeinert sich die Erteilung nur (Grundlagen.Wertung.und_mono). -/
theorem erteilung_monoton (m m' : Merkmale)
    (h1 : Verfeinert m.lageRaumAusstattung m'.lageRaumAusstattung) (h2 : Verfeinert m.beschaeftigung m'.beschaeftigung)
    (h3 : Verfeinert m.personal m'.personal) (h4 : Verfeinert m.betriebsrichtlinien m'.betriebsrichtlinien)
    (h5 : Verfeinert m.traegerVerlaesslich m'.traegerVerlaesslich) (h6 : Verfeinert m.verpflichtungserklaerung m'.verpflichtungserklaerung)
    (h7 : Verfeinert m.baurecht m'.baurecht) :
    Verfeinert (erteilung m) (erteilung m') := by
  unfold erteilung
  exact und_mono h1 (und_mono h2 (und_mono h3 (und_mono h4 (und_mono h5 (und_mono h6 h7)))))

/-! ## Versagung und Auflagen (§ 16 Abs 6 und 7) -/

/-- § 16 Abs 7: Die Bewilligung ist zu versagen, wenn die Voraussetzungen nicht gegeben sind und durch Auflagen nach Abs 6 nicht
    hergestellt werden können. `erfuellt`: Ergebnis der Erteilung; `behebbar`: Wertung, ob Auflagen helfen können (Eingabe). -/
def versagung (erfuellt behebbar : Wertung) : Wertung :=
  und (nicht erfuellt) (nicht behebbar)

/-- Sind die Voraussetzungen erfüllt, wird nicht versagt (`nein`), gleich welche Wertung die Behebbarkeit hat. -/
theorem versagung_bei_erfuellt (b : Wertung) : versagung .ja b = .nein := by
  cases b <;> rfl

/-- Fehlt eine Voraussetzung, aber Auflagen können sie herstellen, wird nicht versagt. Können sie es nicht, wird versagt. -/
theorem versagung_nur_ohne_behebung :
    versagung .nein .ja = .nein ∧ versagung .nein .nein = .ja ∧ versagung .nein .offen = .offen := by
  decide

/-- Höchstdauer einer Auflagenfrist in Jahren: zwei Jahre (Abs 6 Satz 3), für eine Übernahme fünf Jahre (Abs 7a). -/
def auflagenfristHoechstJahre (uebernahme : Bool) : Nat :=
  if uebernahme then 5 else 2

/-- Eine Auflagenfrist von `jahre` Jahren ist zulässig, wenn sie die Höchstdauer nicht übersteigt. -/
def auflagenfristInHoechstgrenze (uebernahme : Bool) (jahre : Nat) : Bool :=
  decide (jahre ≤ auflagenfristHoechstJahre uebernahme)

/-- **Grenzen der Auflagenfrist:** zwei Jahre ja, drei nein (Grundfall); fünf ja, sechs nein (Übernahme). -/
theorem auflagenfrist_grenzen :
    auflagenfristInHoechstgrenze false 2 = true ∧ auflagenfristInHoechstgrenze false 3 = false ∧
      auflagenfristInHoechstgrenze true 5 = true ∧ auflagenfristInHoechstgrenze true 6 = false := by
  decide

/-- Eine Verlängerung nach Abs 6 Satz 4 ist zulässig, wenn sie höchstens zwei Jahre beträgt und der Antrag vor dem Ablauf
    gestellt wurde (Tatsache, Eingabe). Jede Verlängerung wird für sich geprüft (Annahme 2). -/
def verlaengerungInHoechstgrenze (verlaengerungJahre : Nat) (antragVorAblauf : Bool) : Bool :=
  decide (verlaengerungJahre ≤ 2) && antragVorAblauf

/-- **Grenze der Verlängerung:** Zwei Jahre vor dem Ablauf beantragt sind zulässig; drei Jahre sind es nie, und nach dem Ablauf
    beantragt auch zwei Jahre nicht. -/
theorem verlaengerung_grenze :
    verlaengerungInHoechstgrenze 2 true = true ∧ verlaengerungInHoechstgrenze 3 true = false ∧
      verlaengerungInHoechstgrenze 2 false = false := by
  decide

/-! ## Entziehung (§ 16 Abs 8) -/

/-- § 16 Abs 8 lit a: Der Betrieb hat „durch drei Jahre geruht“, wenn der Ruhebeginn, um drei Jahre (`plusJahre`, Annahme 1)
    verlängert, nicht nach dem heutigen Tag liegt. -/
def ruheDreiJahre (ruheBeginn heute : Datum) : Bool :=
  (ruheBeginn.plusJahre 3).toTag ≤ heute.toTag

/-- **Beispiel:** Ruhen seit dem 1. Februar 2024 ist am 1. Februar 2027 erreicht, am 31. Januar 2027 noch nicht. -/
theorem ruhe_drei_jahre :
    ruheDreiJahre ⟨2024, 2, 1⟩ ⟨2027, 2, 1⟩ = true ∧ ruheDreiJahre ⟨2024, 2, 1⟩ ⟨2027, 1, 31⟩ = false := by
  decide

/-- § 16 Abs 8: Die Bewilligung ist zu entziehen, wenn einer der genannten Gründe vorliegt. Die Gründe sind Tatsachen (Eingaben):
    das Ruhen über drei Jahre (lit a), die nicht selbst weitergeführte Einrichtung (lit b), die nicht mehr weiter betriebene
    Einrichtung (lit c) und die nicht fristgerecht erfüllten Auflagen (lit e). Die Voraussetzungen nach lit d bleiben
    offen (Nicht modelliert). -/
def entzugDurchGruende (ruheDrei nichtSelbstGefuehrt nichtWeiterBetrieben auflagenVersaeumt : Bool) : Bool :=
  ruheDrei || nichtSelbstGefuehrt || nichtWeiterBetrieben || auflagenVersaeumt

/-- **Grenze und Gegenbeispiel:** `false` heißt nur: keiner der vier modellierten Gründe liegt vor. Lit d (Voraussetzungen nach Abs 2)
    ist nicht erfasst, deshalb ist `false` nicht „kein Entzug“. Die versäumte Auflagenfrist allein genügt. -/
theorem entzug_durch_gruende :
    entzugDurchGruende false false false false = false ∧
      entzugDurchGruende false false false true = true ∧
      entzugDurchGruende true false false false = true := by
  decide

end AustrianLawLean.KtnHG.Bewilligung
