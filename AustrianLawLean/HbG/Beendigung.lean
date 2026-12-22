import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Hausbesorgergesetz: Probezeit, Kündigung, Kündigungsschutz bei Dienstwohnung und Räumung (§§ 18 bis 24 HbG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970, zuletzt geändert
durch BGBl. I Nr. 138/2013 (Gesetzesnummer `10008251`), alle Paragraphen in der geltenden Fassung seit 1. 7. 1970
(§ 20 seit 1. 1. 1975): § 18 (`NOR12096156`), § 19 (`NOR12096157`), § 20 (`NOR12096158`), § 21 (`NOR12096159`), § 22
(`NOR12096160`), § 23 (`NOR12096161`), § 24 (`NOR12096162`), § 13 (`NOR12096149`).

Zitate:
* **§ 18 Abs 2 HbG:** „Ein Dienstverhältnis auf Probe kann rechtswirksam nur schriftlich und für die Höchstdauer von zwei Monaten
  vereinbart werden, in dieser Zeit kann es von beiden Teilen jederzeit ohne Angabe von Gründen gelöst werden. Soweit die
  Vereinbarung die Höchstdauer von zwei Monaten überschreitet, gilt sie hinsichtlich dieses Teiles als nicht gesetzt.“
* **§ 18 Abs 3 bis 5 HbG:** „(3) Ist das Dienstverhältnis ohne Zeitbestimmung eingegangen oder fortgesetzt worden, so kann es von
  jedem Teil zum Ende eines Kalendermonats durch Kündigung gelöst werden. (4) Die Kündigungsfrist beträgt a) für den Hauseigentümer
  sechs Wochen und erhöht sich nach zehnjähriger Dauer des Dienstverhältnisses auf drei Monate, b) für den Hausbesorger einen Monat.
  (5) Die Kündigungsfristen nach Abs. 4 können durch Vereinbarung bis zu einem halben Jahr ausgedehnt werden, doch darf die vom
  Hauseigentümer einzuhaltende Frist nicht kürzer sein als die mit dem Hausbesorger vereinbarte Kündigungsfrist.“
* **§ 18 Abs 6 und 7 HbG:** „(6) Steht dem Hausbesorger eine Dienstwohnung (§ 13) zu, so kann der Hauseigentümer nur aus
  erheblichen Gründen kündigen. Solche liegen insbesondere vor, a) wenn durch ein grobes Verschulden des Hausbesorgers ein Schaden
  für das Haus, für den Hauseigentümer oder die Hausbewohner herbeigeführt wird, b) wenn sich der Hausbesorger dem Hauseigentümer,
  dessen Stellvertreter oder den Hausbewohnern gegenüber trotz vorheriger schriftlicher Verwarnung durch den Hauseigentümer
  fortgesetzt ungebührlich benimmt, c) wenn der Hausbesorger im Dienste untreu ist, sich in seiner Tätigkeit ohne Wissen oder Willen
  des Hauseigentümers von dritten Personen unberechtigte Vorteile zuwenden läßt, oder wenn er sich einer Handlung schuldig macht, die
  ihn des Vertrauens des Hauseigentümers unwürdig erscheinen läßt, d) wenn der Hausbesorgerposten überhaupt aufgelassen wird. (7) Die
  Kündigung ist auch dann zulässig, wenn dem Hausbesorger gleichzeitig vom Hauseigentümer eine andere entsprechende Wohnung zur
  Verfügung gestellt wird, die den gesundheits-, bau- und feuerpolizeilichen Vorschriften entspricht und zur Befriedigung des
  Wohnbedürfnisses des Hausbesorgers und der mit ihm im gemeinsamen Haushalt wohnenden Personen ausreicht. Das Anbieten einer mit
  einem anderen Hausbesorgerposten verbundenen Dienstwohnung ist nicht als geeigneter Ersatz anzusehen.“
* **§ 19 HbG:** „(1) Das Dienstverhältnis kann, wenn es für bestimmte Zeit eingegangen wurde, vor Ablauf dieser Zeit, sonst aber
  ohne Einhaltung einer Kündigungsfrist von jedem Teile aus wichtigen Gründen gelöst werden. (2) In einem solchen Fall hat der
  Hausbesorger die Dienstwohnung binnen 14 Tagen zu räumen.“
* **§ 22 Abs 1 und 2 HbG:** „(1) Ist dem Hausbesorger eine Dienstwohnung gemäß § 13 Abs. 1 eingeräumt, so hat die Kündigung (§ 18)
  des Dienstverhältnisses durch den Hauseigentümer gerichtlich zu erfolgen. […] Der die Kündigung erklärende Hauseigentümer hat in
  dieser Erklärung die Gründe hiefür kurz anzuführen; andere Gründe kann er später nicht geltend machen. (2) Die Frist zur Erhebung
  von Einwendungen beträgt 14 Tage von der Zustellung an gerechnet.“
* **§ 23 Abs 1 bis 3 HbG:** „(1) Kann ein Hausbesorger in den Fällen der §§ 18 bis 21 für die von ihm zu räumende Dienstwohnung
  keinen oder nur einen offenbar unzulänglichen Ersatz finden, so hat ihm das Bezirksgericht, in dessen Sprengel das Haus liegt, auf
  Antrag eine Verlängerung der Räumungsfrist zu bewilligen, wenn die besonderen Umstände des Falles eine solche Verzögerung der
  Räumung ohne unverhältnismäßige Nachteile für das Haus, den Hauseigentümer oder die Hausbewohner zulassen. (2) Der Antrag ist in
  den Fällen des § 18 spätestens 14 Tage, in den Fällen der §§ 20 und 21 spätestens vier Tage vor Ablauf der Räumungsfrist zu
  stellen. […] (3) Die Verlängerung der Räumungsfrist ist bis zu einem kalendermäßig bestimmten Termin, und zwar in den Fällen der
  §§ 18 und 21 um höchstens fünf Monate, in den Fällen des § 20 um höchstens vier Wochen zu bewilligen.“
* **§ 24 Abs 2 bis 4 HbG:** „(2) Die Räumungsfrist beträgt einen Monat, wenn das Dienstverhältnis des verstorbenen Hausbesorgers
  ohne Unterbrechung weniger als fünf Jahre gedauert hat. Sie erhöht sich auf zwei Monate, wenn das Dienstverhältnis ohne
  Unterbrechung fünf Jahre, auf drei Monate, wenn es zehn Jahre gedauert hat. (3) Die Räumungsfrist beträgt unter der Voraussetzung,
  daß die Hinterbliebenen die Hausbesorgerdienste weiter verrichten, drei Monate. Sie erhöht sich auf fünf Monate, wenn das
  Dienstverhältnis des verstorbenen Hausbesorgers zwei Jahre gedauert hat. (4) Der Lauf der Räumungsfrist gemäß Abs. 2 und 3 beginnt
  mit dem Tag des Todes des Hausbesorgers. […]“
* **§ 13 Abs 5 HbG:** „Steht dem Hausbesorger im Zeitpunkt der Begründung des Dienstverhältnisses eine der ihm sonst zustehenden
  Dienstwohnung (Abs. 1 und § 30) entsprechende Wohnung zur Verfügung, so kann er auf den Anspruch auf Dienstwohnung schriftlich
  verzichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026 im RIS: Justiz mit den Normen „HbG §18“ (38 Treffer, zehn gezeigt und gelesen), „HbG §22“ (12 Treffer,
zehn gezeigt), „HbG §13“ (acht Treffer), „HbG §19“ und „HbG §23“ und „HbG §24“ (je keine Treffer). Gelesen im Wortlaut der Rechtssätze:

* **OGH RS0061453** (9 ObA 279/89, 9 ObA 104/06v; ECLI:AT:OGH0002:1989:RS0061453) und **RS0063068** (4 Ob 20/82 und weitere;
  ECLI:AT:OGH0002:1983:RS0063068) (`ECLI:AT:OGH0002:1989:RS0061453`): »Darauf, ob die Wohnungsbedürfnisse des Hausbesorgers bereits anderweitig gedeckt sind, kommt es
  bei den zwingenden Kündigungsbeschränkungen der §§ 18 Abs 6 und § 22 Abs 1 HbG nicht an.« (RS0061453); (`ECLI:AT:OGH0002:1983:RS0063068`) »Wenn die Hausbesorger eine
  schriftliche Verzichtserklärung im Sinne des § 13 Abs 5 HbG nicht abgegeben haben, kommen ihnen die - zwingenden (§ 28 HbG) -
  Kündigungsschutzbestimmungen der §§ 18 Abs 6, 22 Abs 1 HbG ohne Rücksicht darauf zugute, ob ihre Wohnbedürfnisse möglicherweise
  bereits anderweitig gedeckt sind.« (RS0063068). **Rechtsprechungssatz** `schutz_unabhaengig_von_anderer_wohnung` (ausgewiesen:
  der Satz gilt, weil das Feld `Kuendigungslage.wohnbeduerfnisAnderweitigGedeckt` nirgends gelesen wird; die Rechtsprechung ist
  der Grund dafür, dass es nicht gelesen werden darf).
* **OGH RS0112894** (8 ObA 298/99b und weitere; ECLI:AT:OGH0002:1999:RS0112894): »Der durch § 18 Abs 6 HbG gewährte Kündigungsschutz ist
  davon abhängig, dass dem Hausbesorger eine Dienstwohnung zusteht. Ist das nicht der Fall, besteht auch kein Kündigungsschutz.
  Demgemäß kann gemäß § 18 Abs 7 HbG dem Hausbesorger ohne Vorliegen eines der in § 18 Abs 6 HbG genannten Gründe gekündigt werden,
  wenn ihm gleichzeitig vom Hauseigentümer eine andere entsprechende Wohnung zur Verfügung gestellt wird. Durch ein solches Angebot
  des Hauseigentümers wird daher der besondere Kündigungsschutz nach § 18 Abs 6 HbG beseitigt, wobei ein solches Angebot aber nur
  dem Schutz vor Obdachlosigkeit Rechnung trägt, aber keinerlei arbeitsvertragliche Komponente aufweist.« Nur Quelle (bestätigt den
  Wortlaut von Abs 6 und 7), **kein Rechtsprechungssatz**.
* **OGH RS0112895** (8 ObA 298/99b, 9 ObA 102/14m, 8 ObA 44/16b; ECLI:AT:OGH0002:1999:RS0112895): »Ein Hausbesorger, der unter den
  Voraussetzungen des § 134b ArbVG Arbeitnehmer im Sinne des § 36 ArbVG ist und dem im Sinne des § 18 Abs 7 HbG unter Beistellung
  einer Ersatzwohnung gekündigt wird, kann sich auf den Schutz des § 105 ArbVG berufen.« Das Ergebnis `Kuendigung.zulaessigMitErsatzwohnung`
  sagt daher nur, dass das **HbG** der Kündigung nicht entgegensteht; der allgemeine Kündigungsschutz des ArbVG ist nicht modelliert.
* **OGH RS0063046** (4 Ob 140/60 und weitere; ECLI:AT:OGH0002:1960:RS0063046): »Die entsprechende Ersatzwohnung muss auch einen
  erschwinglichen Mietzins aufweisen.« Das gehört zur Wertung „entsprechend“ (Parameter `Kuendigungslage.ersatzwohnung`); der
  Wortlaut des Abs 7 nennt den Mietzins nicht. Quelle der Wertung, kein Satz.
* **OGH RS0063161, RS0063170 und RS0063177** (4 Ob 67/76 und weitere; ECLI:AT:OGH0002:1976:RS0063161, …RS0063170, …RS0063177) zu Abs 6 lit d (`ECLI:AT:OGH0002:1976:RS0063161`): »Der Kündigungsgrund ist nur gegeben, wenn der Hauseigentümer wichtige Gründe für die Auflassung des
  Hausbesorgerpostens nachweist und wenn die erste Absicht der Auflassung erwiesen wird.« (RS0063161); (`ECLI:AT:OGH0002:1976:RS0063170`) »Die Auflassung des
  Hausbesorgerpostens darf nicht zum Schein erfolgen […]; die Auflassung liegt auch nicht im Belieben des Hauseigentümers.«
  (RS0063170); (`ECLI:AT:OGH0002:1976:RS0063177`) »Eine Auflassung des Postens ist anzunehmen, wenn Miteigentümer, Mieter usw die gesamten Hausbesorgerarbeiten
  unentgeltlich übernehmen oder wenn diese von deren Bediensteten im Rahmen ihrer sonstigen Beschäftigung verrichtet werden.«
  (RS0063177). Das Modell nimmt die **festgestellten** Gründe als Eingabe (`Kuendigungslage.gruende`); ob eine Auflassung im Sinn
  dieser Rechtssätze vorliegt, ist nicht modelliert.
* **OGH RS0063239** (4 Ob 67/76 und weitere; ECLI:AT:OGH0002:1976:RS0063239): »Das Vorliegen anderer, als der in der Kündigung
  geltend gemachten Kündigungsgründe ist gemäß § 22 HbG nicht zu untersuchen.« Bestätigt § 22 Abs 1 Satz 3; deshalb sind in
  `Kuendigungslage.gruende` nur die in der Kündigung angeführten Gründe zu erfassen. Quelle, kein Rechtsprechungssatz.

## Befunde

* **Die Frist des Hauseigentümers ist immer länger als die des Hausbesorgers** (`eigentuemer_frist_laenger`): Welche der beiden
  gesetzlichen Fristen auch gilt (sechs Wochen oder drei Monate gegen einen Monat), die des Hauseigentümers hat auch im ungünstigsten
  Fall der Kalenderlage mehr Tage als die längste Ein-Monats-Frist des Hausbesorgers (mindestens 42 gegen höchstens 31 Tage).
* **Feststehend schlägt offen** (`grund_schlaegt_offen`, `grund_ersatzwohnung_ohne_einfluss`): Steht in der Kündigung ein erheblicher Grund fest, bleibt die offene Wertung
  der Ersatzwohnung ohne Einfluss; `Kuendigung.ersatzwohnungOffen` entsteht nur ohne festgestellten Grund. Die Funktion `pruefen` ist
  monoton (`pruefen_monoton`).
* **Hinterbliebene stehen sich bei Weiterarbeit nie schlechter** (`weiterdienst_nie_kuerzer`): Verrichten die Hinterbliebenen die
  Hausbesorgerdienste weiter, ist die Räumungsfrist nach dem Tod für jede Dienstdauer mindestens so lang wie ohne (drei bis fünf
  gegen einen bis drei Monate).
* **Antragsfrist nach der Art der Auflösung** (`antrag_bei_entlassung_spaeter`, `entlassung_verlaengerung_kuerzer`): Der Antrag auf
  Verlängerung der Räumungsfrist ist bei Kündigung 14 Tage, bei Entlassung und Austritt vier Tage vor Ablauf der Räumungsfrist zu
  stellen; was nach Kündigung rechtzeitig ist, ist es nach Entlassung auch. Die Verlängerung nach Entlassung (vier Wochen) ist immer
  kürzer als die nach Kündigung oder Austritt (fünf Monate).

**Annahmen:** (1) Die Kündigungsfristen und Räumungsfristen in Monaten und Wochen folgen der Zählweise von `Grundlagen.Datum`
(`Datum.plusMonate`, `Datum.plusTage`; der Tag des Zugangs zählt nicht mit; die Klemmregel für kürzere Monate und die Verschiebung
von Sonn- und Feiertagen, § 903 ABGB, sind dort bzw. nicht modelliert). (2) „Dienstjahre“ sind vollendete Jahre ununterbrochener
Dauer. (3) Der Termin der Kündigung nach § 18 Abs 3 ist der erste Monatsletzte, der nicht vor dem Ablauf der Frist liegt (**Lesart**:
Das Gesetz sagt nur „zum Ende eines Kalendermonats“ und nennt die Frist; dass der erste so erreichbare Monatsletzte der früheste
mögliche Termin ist, ist die Zusammenschau beider Regeln). (4) „spätestens 14 Tage“ vor Ablauf der Räumungsfrist in § 23 Abs 2
ist so gelesen, dass die Tageszahl des Antrags plus 14 die Tageszahl des Ablaufs nicht übersteigt (**Lesart** der Zählung). (5) Die
Gründe nach lit a bis d gehen als festgestellte Gründe ein (Parameter; „grobes Verschulden“, „ungebührlich“, „Untreue“ und
„Auflassung“ sind Wertungen, die das Gericht trifft); „insbesondere“ lässt weitere erhebliche Gründe zu, die nicht modelliert sind.
Daher ist die Sicht `zulaessigW` bei `Kuendigung.keinBenannterGrund` nicht `nein`, sondern `offen`.

## Nicht modelliert

* Sonstige erhebliche Gründe außer lit a bis d, der allgemeine Kündigungsschutz nach § 105 ArbVG (RS0112895), die Unwirksamkeit
  von Fristen über sechs Monate (Rechtsfolge im Gesetz nicht genannt), das gerichtliche Verfahren (§ 22 Abs 1 Satz 2, Abs 3),
  die Einwendungsfrist des § 22 Abs 2 (14 Tage von der Zustellung) samt Verbesserung (RS0115562) und Verschiebung auf einen Werktag.
* Entlassungs- und Austrittsgründe (§§ 20, 21), die Bedingungen des wirksamen Verzichts auf die Dienstwohnung (§ 13 Abs 5: entsprechende
  Wohnung bei Begründung; im Modell ein Pflichtfeld „wirksam verzichtet“), die Räumungsfrist nach Kündigung (im Gesetz nicht genannt),
  Widerruf der Verlängerung, Teilräumung und Weiterleistung der Dienste (§ 23 Abs 4 bis 9, § 24 Abs 4 und 5), Zeugnis und
  Sicherstellung (§§ 25, 26).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 Abs 5, 18 bis 24 HbG, OGH RS0061453, RS0063068 | `eigentuemer_frist_laenger`, `grund_schlaegt_offen`, `pruefen_monoton`, `weiterdienst_nie_kuerzer`, `schutz_unabhaengig_von_anderer_wohnung`

namespace AustrianLawLean.HbG.Beendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Probezeit (§ 18 Abs 2) -/

/-- § 18 Abs 2: Wirksame Dauer eines Dienstverhältnisses auf Probe in Monaten: nur bei schriftlicher Vereinbarung, höchstens zwei
    Monate; was darüber liegt, „gilt … als nicht gesetzt“; ohne Schriftform keine Probezeit. -/
def probezeitMonate (schriftlich : Bool) (vereinbart : Nat) : Nat :=
  if schriftlich then min 2 vereinbart else 0

/-- **Satz (Höchstdauer):** Die wirksame Probezeit beträgt nie mehr als zwei Monate, ganz gleich, was vereinbart wurde. -/
theorem probezeit_hoechstens_zwei (s : Bool) (v : Nat) : probezeitMonate s v ≤ 2 := by
  unfold probezeitMonate
  split <;> omega

/-- **Beispiel (Grenze beidseitig):** Zwei vereinbarte Monate gelten voll, drei nur zwei; mündlich vereinbart gilt keine. -/
theorem probezeit_grenzen :
    probezeitMonate true 2 = 2 ∧ probezeitMonate true 3 = 2 ∧ probezeitMonate true 1 = 1 ∧ probezeitMonate false 2 = 0 := by decide

/-! ## Kündigungsfristen und -termin (§ 18 Abs 3 bis 5) -/

/-- Wer kündigt (§ 18 Abs 4). -/
inductive Kuendiger where
  | hauseigentuemer
  | hausbesorger
  deriving DecidableEq, Repr

/-- Eine Frist in Wochen oder Monaten. -/
inductive Frist where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Kürzeste Länge der Frist in Tagen (Wochen: 7 je Woche; Monate: `Datum.monateUntergrenze`). -/
def Frist.minTage : Frist → Nat
  | .wochen n => 7 * n
  | .monate n => Datum.monateUntergrenze n

/-- Längste Länge der Frist in Tagen (Wochen: 7 je Woche; Monate: `Datum.monateObergrenze`). -/
def Frist.maxTage : Frist → Nat
  | .wochen n => 7 * n
  | .monate n => Datum.monateObergrenze n

/-- § 18 Abs 4: gesetzliche Kündigungsfrist des Hauseigentümers: sechs Wochen, nach zehnjähriger Dauer drei Monate; des
    Hausbesorgers: ein Monat. -/
def gesetzlicheFrist (k : Kuendiger) (dienstjahre : Nat) : Frist :=
  match k with
  | .hauseigentuemer => if 10 ≤ dienstjahre then .monate 3 else .wochen 6
  | .hausbesorger => .monate 1

/-- § 18 Abs 5 Satz 1: Eine Vereinbarung kann die Frist „bis zu einem halben Jahr“ ausdehnen. Geprüft wird **nur die Obergrenze**
    (höchstens sechs Monate); dass es eine Ausdehnung und keine Verkürzung unter die gesetzliche Frist sein muss, prüft das Modell
    nicht (Verkürzungen schließt § 28 HbG zwingend aus, nicht modelliert). -/
def obergrenzeAusdehnungEingehalten (monate : Nat) : Bool := decide (monate ≤ 6)

/-- Die Frist `a` ist **sicher** kürzer als `b`: Auch ihre längste Länge ist kürzer als die kürzeste von `b`. -/
def Frist.sicherKuerzer (a b : Frist) : Bool := decide (a.maxTage < b.minTage)

/-- § 18 Abs 5 Satz 2: Die vom Hauseigentümer einzuhaltende Frist `e` darf nicht kürzer sein als die mit dem Hausbesorger vereinbarte
    `h`. Eine Wertung wegen der Kalenderlage: `ja` bei gleichen Fristen; `nein`, wenn `e` sicher kürzer ist als `h` (längste Länge von `e` unter der kürzesten
    von `h`); `ja`, wenn `e` sicher nicht kürzer ist (kürzeste Länge von `e` mindestens die längste von `h`); sonst `offen` (etwa
    13 Wochen gegen drei Monate: je nach Monaten kürzer oder nicht). -/
def eigentuemerFristZulaessig (e h : Frist) : Wertung :=
  if e = h then .ja
  else if e.sicherKuerzer h then .nein
  else if decide (h.maxTage ≤ e.minTage) then .ja
  else .offen

/-- **Satz (Frist des Hauseigentümers immer länger):** Für jede Dienstdauer hat die gesetzliche Frist des Hauseigentümers mindestens
    so viele Tage, wie die gesetzliche Frist des Hausbesorgers höchstens haben kann (42 gegen 31). -/
theorem eigentuemer_frist_laenger (dj : Nat) :
    (gesetzlicheFrist .hausbesorger dj).maxTage < (gesetzlicheFrist .hauseigentuemer dj).minTage := by
  by_cases h : 10 ≤ dj
  · simp only [gesetzlicheFrist, h, ↓reduceIte]; decide
  · simp only [gesetzlicheFrist, h, ↓reduceIte]; decide

/-- **Beispiel (Grenze beidseitig, zehn Jahre):** Nach neun vollendeten Jahren sechs Wochen, nach zehn drei Monate; der
    Hausbesorger hat stets einen Monat. -/
theorem frist_grenzen :
    gesetzlicheFrist .hauseigentuemer 9 = .wochen 6 ∧ gesetzlicheFrist .hauseigentuemer 10 = .monate 3 ∧
    gesetzlicheFrist .hausbesorger 0 = .monate 1 ∧ gesetzlicheFrist .hausbesorger 40 = .monate 1 := by decide

/-- **Beispiel (Grenze beidseitig, ein halbes Jahr):** Sechs Monate Ausdehnung gehen, sieben nicht. Sechs Wochen des Hauseigentümers
    sind gegen eine vereinbarte Frist des Hausbesorgers von einem Monat zulässig, gegen zwei Monate nicht; 13 Wochen gegen drei
    Monate sind offen (91 Tage gegen 89 bis 92), vier Wochen gegen einen Monat ebenfalls (28 Tage gegen 28 bis 31). -/
theorem ausdehnung_grenzen :
    obergrenzeAusdehnungEingehalten 6 = true ∧ obergrenzeAusdehnungEingehalten 7 = false ∧
    eigentuemerFristZulaessig (.wochen 6) (.monate 1) = .ja ∧ eigentuemerFristZulaessig (.wochen 6) (.monate 2) = .nein ∧
    eigentuemerFristZulaessig (.monate 3) (.monate 3) = .ja ∧ eigentuemerFristZulaessig (.wochen 13) (.monate 3) = .offen ∧
    eigentuemerFristZulaessig (.wochen 4) (.monate 1) = .offen := by decide

/-- **Beispiel (Hilfssatz zur Lesart):** Sechs Wochen (42 Tage) liegen immer zwischen einem Monat (höchstens 31) und zwei
    Monaten (mindestens 59 Tage): Der Vergleich gegen ganze Monate ist unabhängig von der Kalenderlage. -/
theorem monat_gegen_wochen_klar :
    (Frist.monate 1).maxTage < (Frist.wochen 6).minTage ∧ (Frist.wochen 6).maxTage < (Frist.monate 2).minTage := by decide

/-- Der letzte Tag des Monats, in den `d` fällt. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Der Tag, an dem die Frist `f` nach dem Zugang der Kündigung am `zugang` abläuft (Annahme 1: Wochen mit `Datum.plusTage`, Monate
    mit `Datum.plusMonate`). -/
def Frist.ablauf (f : Frist) (zugang : Datum) : Datum :=
  match f with
  | .wochen n => Datum.plusTage zugang (7 * n)
  | .monate n => Datum.plusMonate zugang n

/-- § 18 Abs 3 und 4: Der früheste Kündigungstermin: der erste Monatsletzte, der nicht vor dem Ablauf der Frist liegt (**Lesart**,
    Annahme 3). -/
def fruehesterTermin (zugang : Datum) (f : Frist) : Datum := monatsende (f.ablauf zugang)

/-- **Satz (Termin nach dem Fristablauf):** Der früheste Termin liegt für jedes gültige Datum des Fristablaufs nicht vor diesem. -/
theorem termin_nicht_vor_ablauf (d : Datum) (hd : d.gueltig = true) : Datum.le d (monatsende d) = true := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨_, _⟩, _⟩, h4⟩ := hd
  simp [Datum.le, monatsende, h4]

/-- **Satz (Monatsletzter):** Der Termin ist stets der letzte Tag eines Monats. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem termin_ist_monatsletzter (d : Datum) : (monatsende d).tag = Datum.tageImMonat (monatsende d).jahr (monatsende d).monat := rfl

set_option maxRecDepth 20000 in
/-- **Beispiele (Kündigung zum Monatsende):** Zugang am 15. März 2026, sechs Wochen: Fristablauf 26. April, Termin 30. April. Zugang
    am 19. März: Fristablauf 30. April, Termin 30. April; Zugang am 20. März: Fristablauf 1. Mai, Termin 31. Mai. Zugang am
    31. Jänner 2027, ein Monat: Fristablauf (kürzerer Monat) 28. Februar, Termin 28. Februar. -/
theorem termin_beispiele :
    fruehesterTermin ⟨2026, 3, 15⟩ (.wochen 6) = ⟨2026, 4, 30⟩ ∧
    (Frist.wochen 6).ablauf ⟨2026, 3, 19⟩ = ⟨2026, 4, 30⟩ ∧ fruehesterTermin ⟨2026, 3, 19⟩ (.wochen 6) = ⟨2026, 4, 30⟩ ∧
    (Frist.wochen 6).ablauf ⟨2026, 3, 20⟩ = ⟨2026, 5, 1⟩ ∧ fruehesterTermin ⟨2026, 3, 20⟩ (.wochen 6) = ⟨2026, 5, 31⟩ ∧
    fruehesterTermin ⟨2027, 1, 31⟩ (.monate 1) = ⟨2027, 2, 28⟩ := by decide

/-! ## Kündigungsschutz bei Dienstwohnung (§ 18 Abs 6 und 7, § 22 Abs 1) -/

/-- Die benannten erheblichen Gründe des § 18 Abs 6 lit a bis d. -/
inductive Grund where
  /-- lit a: grobes Verschulden, das einen Schaden herbeiführt. -/
  | grobesVerschulden
  /-- lit b: fortgesetzt ungebührliches Benehmen trotz vorheriger schriftlicher Verwarnung. -/
  | ungebuehrlichesBenehmen
  /-- lit c: Untreue, unberechtigte Vorteile oder vertrauensunwürdige Handlung. -/
  | untreue
  /-- lit d: der Hausbesorgerposten wird aufgelassen (RS0063161, RS0063170, RS0063177). -/
  | postenAufgelassen
  deriving DecidableEq, Repr

/-- Die Lage einer Kündigung durch den Hauseigentümer. Tatsachen sind Pflichtfelder; die Wertung hat die Voreinstellung `offen`. -/
structure Kuendigungslage where
  /-- § 13 Abs 5: Der Hausbesorger hat wirksam schriftlich auf die Dienstwohnung verzichtet (dass ihm bei der Begründung
      des Dienstverhältnisses eine „entsprechende Wohnung zur Verfügung“ stand, ist in der Tatsache enthalten). -/
  wirksamVerzichtetAufDienstwohnung : Bool
  /-- Sind die Wohnbedürfnisse des Hausbesorgers anderweitig gedeckt? Nach RS0061453 und RS0063068 ohne Bedeutung für den Schutz;
      das Feld wird nicht gelesen. -/
  wohnbeduerfnisAnderweitigGedeckt : Bool
  /-- Die in der Kündigung angeführten und festgestellten erheblichen Gründe (§ 22 Abs 1 Satz 3; RS0063239: andere Gründe sind
      nicht zu untersuchen). Leer, wenn keiner angeführt oder festgestellt ist. -/
  gruende : List Grund
  /-- § 18 Abs 7: Wird gleichzeitig eine andere entsprechende Wohnung zur Verfügung gestellt (gesundheits-, bau- und
      feuerpolizeilich in Ordnung, ausreichend für das Wohnbedürfnis, kein anderer Hausbesorgerposten, nach RS0063046 mit
      erschwinglichem Mietzins)? Eine Wertung. -/
  ersatzwohnung : Wertung := .offen

/-- Ergebnis nach dem HbG. Das Ergebnis sagt nichts über den allgemeinen Kündigungsschutz (§ 105 ArbVG, RS0112895). -/
inductive Kuendigung where
  /-- Kein Anspruch auf Dienstwohnung (wirksamer Verzicht): § 18 Abs 6 schützt nicht, § 18 Abs 3 und 4 genügen. -/
  | ohneDienstwohnungsschutz
  /-- Zulässig, weil ein erheblicher Grund angeführt und festgestellt ist (erster der Liste). -/
  | zulaessigMitGrund (g : Grund)
  /-- Zulässig nach § 18 Abs 7, weil eine entsprechende Ersatzwohnung zur Verfügung gestellt wird. -/
  | zulaessigMitErsatzwohnung
  /-- Offen: kein Grund festgestellt, und ob die Ersatzwohnung entspricht, ist nicht entschieden. -/
  | ersatzwohnungOffen
  /-- Weder ein benannter Grund noch eine entsprechende Ersatzwohnung: nach Abs 6 nur zulässig, wenn ein sonstiger erheblicher
      Grund („insbesondere“) vorliegt; der ist nicht modelliert. Das ist **nicht** „unzulässig“. -/
  | keinBenannterGrund
  deriving DecidableEq, Repr

/-- § 18 Abs 6 und 7, § 13 Abs 5, § 22 Abs 1: Prüfung der Kündigung durch den Hauseigentümer. Feststehende Gründe gehen der offenen
    Wertung der Ersatzwohnung vor. -/
def pruefen (k : Kuendigungslage) : Kuendigung :=
  if k.wirksamVerzichtetAufDienstwohnung then .ohneDienstwohnungsschutz
  else match k.gruende with
    | g :: _ => .zulaessigMitGrund g
    | [] => match k.ersatzwohnung with
      | .ja => .zulaessigMitErsatzwohnung
      | .offen => .ersatzwohnungOffen
      | .nein => .keinBenannterGrund

/-- Sicht als Wertung: ‚Ist die Kündigung nach dem HbG zulässig?‘ `ja` bei feststehendem Ergebnis nach Abs 3, 6 oder 7; sonst `offen`
    (auch bei `keinBenannterGrund`, weil sonstige erhebliche Gründe nicht modelliert sind: nie `nein`). -/
def zulaessigW (k : Kuendigungslage) : Wertung :=
  match pruefen k with
  | .ohneDienstwohnungsschutz | .zulaessigMitGrund _ | .zulaessigMitErsatzwohnung => .ja
  | .ersatzwohnungOffen | .keinBenannterGrund => .offen

/-- **Rechtsprechungssatz (OGH RS0061453, RS0063068; ausgewiesen):** Ob die Wohnbedürfnisse anderweitig gedeckt sind, ändert das
    Ergebnis nie. -/
theorem schutz_unabhaengig_von_anderer_wohnung (k : Kuendigungslage) (b : Bool) :
    pruefen { k with wohnbeduerfnisAnderweitigGedeckt := b } = pruefen k := rfl

/-- **Satz (Feststehend schlägt offen):** Hat der Hausbesorger Anspruch auf die Dienstwohnung und ist ein erheblicher Grund
    festgestellt, ist das Ergebnis nie offen, was auch immer die Wertung der Ersatzwohnung ergibt. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem grund_schlaegt_offen (k : Kuendigungslage) (g : Grund) (rest : List Grund) (h : k.gruende = g :: rest) :
    pruefen k ≠ .ersatzwohnungOffen := by
  unfold pruefen
  rw [h]
  split <;> simp

/-- **Satz (Ersatzwohnung ohne Einfluss bei festgestelltem Grund):** Ist ein erheblicher Grund festgestellt, ändert keine Wertung der
    Ersatzwohnung (`ja`, `nein` oder `offen`) das Ergebnis. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem grund_ersatzwohnung_ohne_einfluss (k : Kuendigungslage) (g : Grund) (rest : List Grund) (h : k.gruende = g :: rest)
    (w : Wertung) : pruefen { k with ersatzwohnung := w } = pruefen k := by
  unfold pruefen
  simp only [h]

/-- **Satz (offen nur ohne Grund und Verzicht):** Das Ergebnis ist genau dann `ersatzwohnungOffen`, wenn kein wirksamer Verzicht
    vorliegt, kein Grund festgestellt ist und die Ersatzwohnung offen ist. -/
theorem offen_gdw (k : Kuendigungslage) :
    pruefen k = .ersatzwohnungOffen ↔
      (k.wirksamVerzichtetAufDienstwohnung = false ∧ k.gruende = [] ∧ k.ersatzwohnung = .offen) := by
  unfold pruefen
  cases h1 : k.wirksamVerzichtetAufDienstwohnung <;> cases h2 : k.gruende <;> cases h3 : k.ersatzwohnung <;> simp

/-- Die Lage als Eingabe: `k'` verfeinert `k`, wenn es sich nur in der Wertung `ersatzwohnung` unterscheidet und diese verfeinert;
    entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kuendigungslage :=
  ⟨fun k k' => ∃ w, k' = { k with ersatzwohnung := w } ∧ Wertung.Verfeinert k.ersatzwohnung w,
   fun k => k.ersatzwohnung ≠ .offen⟩

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Kuendigung.ersatzwohnungOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kuendigung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Kuendigung.ersatzwohnungOffen

/-- **Satz (Monotonie, Schnittstelle):** Entscheidet man die Wertung der Ersatzwohnung, verfeinert sich das Ergebnis: Ein
    entschiedenes Ergebnis bleibt, ein offenes wird entschieden. -/
theorem pruefen_monoton : Grundlagen.WertungSchnittstelle.Monoton pruefen := by
  rintro k k' ⟨w, rfl, hw⟩
  show pruefen k = .ersatzwohnungOffen ∨ pruefen k = pruefen { k with ersatzwohnung := w }
  unfold pruefen
  cases k.wirksamVerzichtetAufDienstwohnung <;> cases k.gruende <;> simp_all [Wertung.Verfeinert] <;>
    rcases hw with hw | hw <;> simp [hw]

/-- **Beispiele (alle Ausgänge):** Ohne Anspruch auf die Dienstwohnung genügt § 18 Abs 3; mit Anspruch und festgestelltem Grund ist die
    Kündigung zulässig, auch bei offener Ersatzwohnung; ohne Grund entscheidet die Wertung der Ersatzwohnung; anderweitig gedeckte
    Wohnbedürfnisse ändern nichts. -/
theorem beispiel_kuendigung :
    pruefen { wirksamVerzichtetAufDienstwohnung := true, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [] } =
      .ohneDienstwohnungsschutz ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [.untreue] } =
      .zulaessigMitGrund .untreue ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [] } =
      .ersatzwohnungOffen ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [],
              ersatzwohnung := .ja } = .zulaessigMitErsatzwohnung ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := true, gruende := [],
              ersatzwohnung := .nein } = .keinBenannterGrund ∧
    zulaessigW { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := true, gruende := [],
                 ersatzwohnung := .nein } = .offen := by
  decide

/-! ## Räumung der Dienstwohnung (§§ 19, 23, 24) -/

/-- Art der Auflösung: Kündigung (§ 18), Entlassung (§ 20), Austritt (§ 21). -/
inductive Aufloesung where
  | kuendigung
  | entlassung
  | austritt
  deriving DecidableEq, Repr

/-- § 19 Abs 2: Räumungsfrist in Tagen bei vorzeitiger Auflösung aus wichtigem Grund (Entlassung, Austritt): 14. Für die Kündigung
    nennt das Gesetz keine Frist (`none`, nicht „null Tage“). -/
def raeumungsfristTage : Aufloesung → Option Nat
  | .kuendigung => none
  | .entlassung => some 14
  | .austritt => some 14

/-- § 23 Abs 2 Satz 1: Spätestens so viele Tage vor Ablauf der Räumungsfrist ist der Antrag auf Verlängerung zu stellen: 14 in den
    Fällen des § 18, vier in den Fällen der §§ 20 und 21. -/
def antragVorlaufTage : Aufloesung → Nat
  | .kuendigung => 14
  | .entlassung => 4
  | .austritt => 4

/-- § 23 Abs 2 Satz 1: Ist der Antrag am Tag `antrag` rechtzeitig, wenn die Räumungsfrist am Tag `ablauf` endet? (Annahme 4,
    Zählweise: Tageszahl des Antrags plus Vorlauf höchstens die Tageszahl des Ablaufs; Daten ab 2000.) -/
def antragRechtzeitig (a : Aufloesung) (antrag ablauf : Datum) : Bool :=
  decide (Datum.toTag antrag + antragVorlaufTage a ≤ Datum.toTag ablauf)

/-- § 23 Abs 3: Höchstdauer der Verlängerung: fünf Monate in den Fällen der §§ 18 und 21, vier Wochen im Fall des § 20. -/
def hoechstverlaengerung : Aufloesung → Frist
  | .kuendigung => .monate 5
  | .austritt => .monate 5
  | .entlassung => .wochen 4

/-- **Satz (Antragsfrist):** Ein nach einer Kündigung rechtzeitiger Antrag ist es nach Entlassung oder Austritt auch (der Vorlauf
    von vier Tagen ist nie länger als der von 14). -/
theorem antrag_bei_entlassung_spaeter (a : Aufloesung) (antrag ablauf : Datum)
    (h : antragRechtzeitig .kuendigung antrag ablauf = true) : antragRechtzeitig a antrag ablauf = true := by
  unfold antragRechtzeitig antragVorlaufTage at *
  cases a <;> simp_all <;> omega

/-- **Satz (Verlängerung nach Entlassung immer kürzer):** Die längste Verlängerung nach Entlassung (vier Wochen, 28 Tage) ist
    kürzer als die kürzeste nach Kündigung oder Austritt (fünf Monate, mindestens 150 Tage). -/
theorem entlassung_verlaengerung_kuerzer :
    (hoechstverlaengerung .entlassung).maxTage < (hoechstverlaengerung .kuendigung).minTage ∧
    (hoechstverlaengerung .entlassung).maxTage < (hoechstverlaengerung .austritt).minTage := by decide

/-- **Beispiele (Grenze beidseitig, § 23 Abs 2):** Endet die Räumungsfrist am 30. April 2026: nach Kündigung ist der Antrag am
    16. April rechtzeitig, am 17. April nicht; nach Entlassung am 26. April rechtzeitig, am 27. April nicht. -/
theorem antrag_grenzen :
    antragRechtzeitig .kuendigung ⟨2026, 4, 16⟩ ⟨2026, 4, 30⟩ = true ∧
    antragRechtzeitig .kuendigung ⟨2026, 4, 17⟩ ⟨2026, 4, 30⟩ = false ∧
    antragRechtzeitig .entlassung ⟨2026, 4, 26⟩ ⟨2026, 4, 30⟩ = true ∧
    antragRechtzeitig .entlassung ⟨2026, 4, 27⟩ ⟨2026, 4, 30⟩ = false ∧
    antragRechtzeitig .austritt ⟨2026, 4, 26⟩ ⟨2026, 4, 30⟩ = true ∧
    antragRechtzeitig .austritt ⟨2026, 4, 27⟩ ⟨2026, 4, 30⟩ = false := by decide

/-- **Beispiel (Räumung nach § 19 Abs 2):** 14 Tage bei Entlassung und Austritt, nach Kündigung nennt das Gesetz keine. -/
theorem raeumung_beispiele :
    raeumungsfristTage .entlassung = some 14 ∧ raeumungsfristTage .austritt = some 14 ∧ raeumungsfristTage .kuendigung = none := by
  decide

/-- § 24 Abs 2 und 3: Räumungsfrist der Hinterbliebenen nach dem Tod des Hausbesorgers in Monaten. Ohne Weiterarbeit: einen Monat,
    bei fünf Dienstjahren zwei, bei zehn drei. Verrichten die Hinterbliebenen die Hausbesorgerdienste weiter: drei Monate, bei zwei
    Dienstjahren fünf. -/
def raeumungsfristTodMonate (dienstjahre : Nat) (hinterbliebeneDienen : Bool) : Nat :=
  if hinterbliebeneDienen then (if 2 ≤ dienstjahre then 5 else 3)
  else if 10 ≤ dienstjahre then 3 else if 5 ≤ dienstjahre then 2 else 1

/-- **Satz (Weiterarbeit nie nachteilig):** Verrichten die Hinterbliebenen die Dienste weiter, ist die Räumungsfrist für jede
    Dienstdauer mindestens so lang wie ohne Weiterarbeit. -/
theorem weiterdienst_nie_kuerzer (dj : Nat) :
    raeumungsfristTodMonate dj false ≤ raeumungsfristTodMonate dj true := by
  unfold raeumungsfristTodMonate
  simp only [Bool.false_eq_true, ↓reduceIte]
  repeat' split
  all_goals omega

/-- **Satz (Monotonie):** Mit längerer Dienstdauer ist die Räumungsfrist nie kürzer (mit und ohne Weiterarbeit). -/
theorem raeumungsfrist_tod_mono (a b : Nat) (h : a ≤ b) (w : Bool) :
    raeumungsfristTodMonate a w ≤ raeumungsfristTodMonate b w := by
  unfold raeumungsfristTodMonate
  cases w <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> repeat' split
  all_goals omega

/-- **Beispiele (Grenzen beidseitig, § 24):** Ohne Weiterarbeit bei 4 Dienstjahren ein Monat, bei 5 zwei, bei 9 zwei, bei 10 drei;
    mit Weiterarbeit bei einem Dienstjahr drei Monate, bei zwei fünf. -/
theorem tod_grenzen :
    raeumungsfristTodMonate 4 false = 1 ∧ raeumungsfristTodMonate 5 false = 2 ∧ raeumungsfristTodMonate 9 false = 2 ∧
    raeumungsfristTodMonate 10 false = 3 ∧ raeumungsfristTodMonate 1 true = 3 ∧ raeumungsfristTodMonate 2 true = 5 := by decide

end AustrianLawLean.HbG.Beendigung
