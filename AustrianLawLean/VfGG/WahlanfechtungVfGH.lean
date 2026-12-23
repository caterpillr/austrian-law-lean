import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VfGG.GrundbausteineVfGH

/-!
# Wahlanfechtung, Volksbegehren, Volksabstimmung, Wählerevidenzen: Gegenstand, Berechtigung, aufschiebende Wirkung (§ 67 VfGG, Art 141 B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 67 (`NOR40166685`), § 85 (`NOR40153308`).

Das Modul erfasst den Eingangsparagraphen des Abschnitts J des VfGG: was angefochten werden kann (die Wahl des Bundespräsidenten, die Wahlen zu den allgemeinen Vertretungskörpern, zum Europäischen Parlament und zu den satzungsgebenden Organen der
gesetzlichen beruflichen Vertretungen, die Wahlen in die Landesregierung und in den Gemeindevorstand und die Ergebnisse von Volksbegehren, Volksabstimmungen, Volksbefragungen und Europäischen Bürgerinitiativen), den Inhalt der Anfechtung, wer
sie einbringen darf (Quoren der Landtags- und Gemeinderatsmitglieder, Wählergruppen mit rechtzeitig vorgelegtem Wahlvorschlag, Wahlwerber), die aufschiebende Wirkung bei bescheidgestützten Anfechtungen und die sinngemäße Anwendung auf Wählerevidenzen.
Die Anfechtungsfrist und das weitere Verfahren stehen in den folgenden Paragraphen des Abschnitts (§ 68 ff VfGG, nicht in diesem Modul). Die Zuständigkeit und die Stattgabe nach Art 141 B-VG stehen in `BVG.VfGHWahlen`; Pflichtinhalt-Bausteine in `VfGG.GrundbausteineVfGH`.

Zitate:
* **§ 67 VfGG:**
  * § 67 Abs 1 Satz 1: „Die Wahl des Bundespräsidenten, die Wahlen zu den allgemeinen Vertretungskörpern, zum Europäischen Parlament und zu den satzungsgebenden Organen (Vertretungskörpern) der gesetzlichen beruflichen Vertretungen, die Wahlen in die Landesregierung und in die mit der Vollziehung betrauten Organe einer Gemeinde (im Folgenden Gemeindevorstand genannt) und die Ergebnisse von Volksbegehren, Volksabstimmungen, Volksbefragungen und Europäischen Bürgerinitiativen können wegen jeder behaupteten Rechtswidrigkeit des Verfahrens (im Folgenden Wahlverfahren genannt) angefochten werden.“
  * § 67 Abs 1 Satz 2: „Eine solche Anfechtung (im Folgenden Wahlanfechtung genannt) hat den begründeten Antrag auf Nichtigerklärung des Wahlverfahrens oder eines bestimmten Teiles desselben zu enthalten.“
  * § 67 Abs 2 Satz 1: „Die Anfechtung der Wahl in die Landesregierung bedarf eines Antrages eines Zehntels der Mitglieder des Landtages, mindestens aber von zwei Mitgliedern, die Anfechtung der Wahl in den Gemeindevorstand des Antrages eines Zehntels der Mitglieder des Gemeinderates, mindestens aber von zwei Mitgliedern.“
  * § 67 Abs 2 Satz 2: „Zur Anfechtung der übrigen im Abs. 1 genannten Wahlen sind Wählergruppen (Parteien) berechtigt, die bei einer durch die Wahlordnung vorgeschriebenen Wahlbehörde Wahlvorschläge für die angefochtene Wahl rechtzeitig vorgelegt haben, und zwar durch ihren zustellungsbevollmächtigten Vertreter.“
  * § 67 Abs 2 Satz 3: „Sieht die Wahlordnung keine derartige Anmeldung von Wahlvorschlägen vor, so richtet sich die Berechtigung zur Anfechtung von Wahlen vor dem Verfassungsgerichtshof nach den besonderen Bestimmungen solcher Wahlordnungen.“
  * § 67 Abs 2 Satz 4: „Eine Wahlanfechtung kann auch der Wahlwerber einbringen, der behauptet, dass ihm die Wählbarkeit im Wahlverfahren rechtswidrig aberkannt wurde.“
  * § 67 Abs 3 Satz 1: „Der Verfassungsgerichtshof hat einer auf die Rechtswidrigkeit eines Bescheides oder einer Entscheidung einer Verwaltungsbehörde oder eines Erkenntnisses oder Beschlusses eines Verwaltungsgerichtes gegründeten Wahlanfechtung auf Antrag der anfechtenden Partei in sinngemäßer Anwendung des § 85 Abs. 2 erster Satz die aufschiebende Wirkung zuzuerkennen.“
  * § 85 Abs 2 Satz 1 (Maßstab der sinngemäßen Anwendung nach § 67 Abs 3 Satz 1; modelliert in `AustrianLawLean.VfGG.AufschiebendeWirkungBeschwerdeVfGH`): „Der Verfassungsgerichtshof hat der Beschwerde auf Antrag des Beschwerdeführers die aufschiebende Wirkung mit Beschluss zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und nach Abwägung der berührten öffentlichen Interessen und Interessen anderer Parteien mit dem Vollzug des angefochtenen Erkenntnisses oder mit der Ausübung der durch das angefochtene Erkenntnis eingeräumten Berechtigung für den Beschwerdeführer ein unverhältnismäßiger Nachteil verbunden wäre.“
  * § 67 Abs 3 Satz 2: „§ 85 Abs. 2 zweiter Satz, Abs. 3 und Abs. 4 ist sinngemäß anzuwenden.“
  * § 67 Abs 4: „Auf das Verfahren über die Aufnahme von Personen in Wählerevidenzen und die Streichung von Personen aus Wählerevidenzen sind die Bestimmungen dieses Abschnittes über Wahlanfechtungen, die auf die Rechtswidrigkeit eines Bescheides oder einer Entscheidung einer Verwaltungsbehörde oder eines Erkenntnisses oder Beschlusses eines Verwaltungsgerichtes gegründet werden, sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 67 (0 Treffer). „0 Treffer“ heißt nur, dass unter „VfGG §67“ im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert,
ist damit nicht geprüft. Nicht abgefragt: VwGH und VfGH (zur Legitimation zur Wahlanfechtung wurde nichts gelesen).

## Spannungen

**Wortlautfragen:**
* **§ 67 Abs 2 Satz 1, „eines Zehntels der Mitglieder des Landtages, mindestens aber von zwei Mitgliedern“:** Ein Zehntel ist eine Verhältniszahl; bei Zahlen, die nicht durch zehn teilbar sind, genügt, wer mindestens ein Zehntel erreicht (`zehntelErreicht`: Zahl der Mitglieder höchstens das Zehnfache der
  Antragszahl). Das Mindestmaß zwei gilt daneben. Ob bei 15 Mitgliedern ein Zehntel (1,5) oder aufgerundet zwei genügen, entscheidet das Mindestmaß; rechnerisch ist beides gleich.
* **§ 67 Abs 2 Satz 2 und 3, „rechtzeitig vorgelegt“:** Wann ein Wahlvorschlag „rechtzeitig“ vorgelegt ist, regelt die Wahlordnung, nicht das VfGG; das Modell nimmt es als Tatsache (Bool). Sieht die Wahlordnung keine Anmeldung von Wahlvorschlägen vor, bestimmt sich die Berechtigung nach deren
  besonderen Bestimmungen (Satz 3): Das Modell lässt sie `offen`.
* **§ 67 Abs 2 Satz 4, „auch der Wahlwerber“:** Die Berechtigung des Wahlwerbers, der behauptet, ihm sei die Wählbarkeit rechtswidrig aberkannt worden, gilt „auch“ neben den Berechtigten der Sätze 1 bis 3; das Modell wendet sie bei jedem Gegenstand an (auch bei der Wahl in die Landesregierung).
* **§ 67 Abs 2 Satz 1 und 2, Wählergruppen bei Wahlen in die Landesregierung oder den Gemeindevorstand:** Satz 2 betrifft die „übrigen“ Wahlen; für die Landesregierung und den Gemeindevorstand bedarf es nach Satz 1 des Antrags der Mitglieder des Vertretungskörpers. Das Modell lässt Wählergruppen dort nicht
  berechtigt sein (`nein`), weil der Satz 1 „bedarf“ sagt.

## Befunde

* **Die Quoren haben beidseitige Grenzen** (`zehntel_grenzen`, `quorum_grenzen`): Bei 40 Mitgliedern genügen vier, drei nicht; bei 11 Mitgliedern genügen zwei (mehr als ein Zehntel), eines nicht (Mindestmaß); bei 10 Mitgliedern genügt eines rechnerisch, aber das Mindestmaß zwei fehlt.
* **Fehlt ein Merkmal, steht es fest** (`berechtigung_waehlergruppe`): Fehlt der Wählergruppe der rechtzeitige Wahlvorschlag oder der zustellungsbevollmächtigte Vertreter, ist sie nicht berechtigt (`nein`). Sieht die Wahlordnung keine Anmeldung vor, greift Satz 2 nicht, und das Ergebnis ist `offen` (Satz 3), auch wenn ein Merkmal fehlt.
* **Die aufschiebende Wirkung verlangt zwei Wertungen** (`aufschiebendeWirkungZuzuerkennen`): kein zwingendes öffentliches Interesse entgegen und unverhältnismäßiger Nachteil; ein feststehendes `nein` einer Seite schlägt eine offene andere.

**Annahmen:**
* Die Zahl der Mitglieder des Landtages bzw. Gemeinderates ist Eingabe (sie ist nach Land und Gemeinde verschieden).
* Die Voraussetzungen der aufschiebenden Wirkung nach § 85 Abs 2 VfGG (zwingende öffentliche Interessen, unverhältnismäßiger Nachteil) sind Wertungen und stehen als Eingaben da. § 85 Abs 2 Satz 1 ist oben nur als Maßstab zitiert; die Bedingung ist hier nicht neu erfunden, sondern die des § 85 Abs 2 Satz 1 in sinngemäßer Anwendung (Beschwerdeführer: anfechtende Partei; angefochtenes Erkenntnis: der Bescheid, die Entscheidung oder das Erkenntnis). `AustrianLawLean.VfGG.AufschiebendeWirkungBeschwerdeVfGH.zuerkennung` modelliert denselben Satz für die Beschwerde und stimmt mit `aufschiebendeWirkungZuzuerkennen` in den Fällen mit Antrag überein (`AustrianLawLean.VfGG.AufschiebendeWirkungBeschwerdeVfGH.zuerkennung_wie_wahlanfechtung`); beim Fehlen eines Antrags gehen die Ausgänge bewusst auseinander (§ 67: `nein`, § 85: `nichtGeregelt`). Die Abwägung mit den Interessen anderer Parteien steckt in der Eingabe `unverhaeltnismaessigerNachteil`.
* **`keineAnmeldung` ist Pflicht des Aufrufers:** Bei Volksbegehren, Volksabstimmung, Volksbefragung und Bürgerinitiative gibt es keine Wahlvorschläge; dort ist `keineAnmeldung := true` zu übergeben (Satz 3, `offen`). Die Funktion leitet das nicht aus dem Gegenstand ab, weil die Wahlordnung (nicht das VfGG) bestimmt, ob eine Anmeldung vorgesehen ist.

## Mutationstest

`tools/mutiere.py`: 42 Mutanten, 41 gültig, 40 getötet, 1 überlebt, 1 ungültig. Der Überlebende vertauscht die Argumente von `Wertung.und` in `aufschiebendeWirkungZuzuerkennen`; die Verknüpfung ist kommutativ, der Mutant ist gleichwertig. Jeder Satz bricht mindestens einen Mutanten. Die Mutanten `zehntelErreicht` statt `quorum` (Mindestzahl zwei) sterben an den Fällen mit einem Mitglied bei zehn Mitgliedern.

## Nicht modelliert

* **Europawahl:** Das Modul rechnet nur § 67 VfGG. § 80 EuWO nennt als Anfechtenden nur den zustellungsbevollmächtigten
  Vertreter; `EuWO.Wahlvorschlag.wahlwerberLegitimation` gibt dem Wahlwerber dort höchstens `offen`, weil keine Entscheidung
  zum Verhältnis beider Vorschriften gefunden wurde.
* @nicht-modelliert p67/abs3/satz2: Verweis auf § 85 Abs 2 zweiter Satz, Abs 3 und 4 VfGG (Begründungspflicht, Zustellung der Beschlüsse, Vollzug, Entscheidung des Präsidenten bei nicht versammeltem Gerichtshof); der Inhalt steht in § 85 (`AustrianLawLean.VfGG.AufschiebendeWirkungBeschwerdeVfGH`).
* Die Frist der Wahlanfechtung und das weitere Verfahren (§ 68 ff VfGG): andere Pakete.
* Die Begründung der Anfechtung und die Entscheidung in der Sache (Rechtswidrigkeit des Wahlverfahrens und ihr Einfluss auf das Ergebnis: `BVG.VfGHWahlen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67 VfGG (Wahlanfechtung: anfechtbare Gegenstände, Quorum eines Zehntels der Landtags- und Gemeinderatsmitglieder, Wählergruppen, Wahlwerber, aufschiebende Wirkung, Wählerevidenzen) | `zehntel_grenzen`, `quorum_grenzen`, `berechtigung_waehlergruppe`, `aufschiebende_wirkung_beispiele`, `anfechtbar_beispiele`

namespace AustrianLawLean.VfGG.WahlanfechtungVfGH

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VfGG.GrundbausteineVfGH

/-! ## Abs 1: Gegenstand und Inhalt -/

/-- Was angefochten werden soll. -/
inductive Gegenstand where
  /-- Die Wahl des Bundespräsidenten. -/
  | bundespraesident
  /-- Die Wahl zu einem allgemeinen Vertretungskörper. -/
  | allgemeinerVertretungskoerper
  /-- Die Wahl zum Europäischen Parlament. -/
  | europaparlament
  /-- Die Wahl der satzungsgebenden Organe der gesetzlichen beruflichen Vertretungen. -/
  | beruflicheVertretung
  /-- Die Wahl in die Landesregierung. -/
  | landesregierung
  /-- Die Wahl in den Gemeindevorstand (das mit der Vollziehung betraute Organ einer Gemeinde). -/
  | gemeindevorstand
  /-- Das Ergebnis eines Volksbegehrens. -/
  | volksbegehren
  /-- Das Ergebnis einer Volksabstimmung. -/
  | volksabstimmung
  /-- Das Ergebnis einer Volksbefragung. -/
  | volksbefragung
  /-- Das Ergebnis einer Europäischen Bürgerinitiative. -/
  | buergerinitiative
  /-- Etwas anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Kann der Gegenstand wegen jeder behaupteten Rechtswidrigkeit des Wahlverfahrens angefochten werden? `ja` bei den zehn genannten Gegenständen, wenn eine Rechtswidrigkeit des Verfahrens behauptet wird; bei einem anderen Gegenstand regelt Abs 1 es nicht (`offen`);
    wird keine Rechtswidrigkeit behauptet, fehlt der Anfechtungsgrund (`nein`).
    @key p67/abs1/satz1 -/
def anfechtbar (g : Gegenstand) (behauptetRechtswidrigkeitDesVerfahrens : Bool) : Wertung :=
  match g with
  | .sonstiges => .offen
  | _ => if behauptetRechtswidrigkeitDesVerfahrens then .ja else .nein

/-- Zwei Gegenstände mit und ohne behauptete Rechtswidrigkeit, und der nicht genannte Gegenstand. -/
theorem anfechtbar_beispiele :
    anfechtbar .bundespraesident true = .ja ∧ anfechtbar .bundespraesident false = .nein ∧
    anfechtbar .volksbegehren true = .ja ∧ anfechtbar .buergerinitiative true = .ja ∧ anfechtbar .gemeindevorstand true = .ja ∧
    anfechtbar .sonstiges true = .offen ∧ anfechtbar .sonstiges false = .offen := by
  decide

/-- Ein Bestandteil der Anfechtung. -/
inductive Antragsteil where
  /-- Der Antrag auf Nichtigerklärung des Wahlverfahrens oder eines bestimmten Teiles desselben. -/
  | nichtigerklaerung
  /-- Die Begründung des Antrags. -/
  | begruendung
  deriving DecidableEq, Repr

/-- Die Wahlanfechtung hat den begründeten Antrag auf Nichtigerklärung des Wahlverfahrens oder eines bestimmten Teiles desselben zu enthalten.
    @key p67/abs1/satz2 -/
def verlangt : List Antragsteil := [.nichtigerklaerung, .begruendung]

/-- Fehlt die Begründung, fehlt genau sie; fehlt der Antrag, fehlt genau er. -/
theorem verlangt_maengel :
    fehlend verlangt [.nichtigerklaerung] = [Antragsteil.begruendung] ∧ fehlend verlangt [.begruendung] = [Antragsteil.nichtigerklaerung] ∧
    fehlend verlangt [.nichtigerklaerung, .begruendung] = [] := by
  decide

/-! ## Abs 2: Berechtigung -/

/-- Erreicht die Zahl `n` ein Zehntel von `gesamt` Mitgliedern? Genau dann, wenn `gesamt` höchstens das Zehnfache von `n` ist. -/
def zehntelErreicht (gesamt n : Nat) : Bool := decide (gesamt ≤ 10 * n)

/-- Grenzfälle beidseitig: bei 40 Mitgliedern genügen vier (genau ein Zehntel), drei nicht; bei 41 genügen vier nicht (4,1 > 4), fünf ja. -/
theorem zehntel_grenzen :
    zehntelErreicht 40 4 = true ∧ zehntelErreicht 40 3 = false ∧ zehntelErreicht 41 4 = false ∧ zehntelErreicht 41 5 = true ∧
    zehntelErreicht 10 1 = true ∧ zehntelErreicht 10 0 = false := by
  decide

/-- Das Quorum der Landtags- und Gemeinderatsmitglieder: ein Zehntel der Mitglieder, mindestens aber zwei Mitglieder.
    @key p67/abs2/satz1 -/
def quorum (gesamt n : Nat) : Bool := zehntelErreicht gesamt n && decide (2 ≤ n)

/-- Bei 40 Mitgliedern vier ja, drei nein; bei 11 genügen zwei, eines nicht (Mindestmaß); bei 10 genügt eines rechnerisch, aber das Mindestmaß zwei fehlt, zwei genügen. -/
theorem quorum_grenzen :
    quorum 40 4 = true ∧ quorum 40 3 = false ∧ quorum 11 2 = true ∧ quorum 11 1 = false ∧
    quorum 10 1 = false ∧ quorum 10 2 = true ∧ quorum 50 5 = true ∧ quorum 50 4 = false := by
  decide

/-- Wer die Anfechtung einbringt. -/
inductive Anfechtender where
  /-- Mitglieder des Landtages bzw. Gemeinderates: `n` Mitglieder. -/
  | mitglieder (n : Nat)
  /-- Eine Wählergruppe (Partei): `wahlvorschlagRechtzeitig` (bei einer durch die Wahlordnung vorgeschriebenen Wahlbehörde rechtzeitig Wahlvorschläge vorgelegt), `durchBevollmaechtigten` (durch den zustellungsbevollmächtigten Vertreter). -/
  | waehlergruppe (wahlvorschlagRechtzeitig durchBevollmaechtigten : Bool)
  /-- Ein Wahlwerber; `wahlbarkeitAberkannt`: er behauptet, ihm sei die Wählbarkeit rechtswidrig aberkannt worden. -/
  | wahlwerber (wahlbarkeitAberkannt : Bool)
  deriving DecidableEq, Repr

/-- Ist der Anfechtende zur Anfechtung berechtigt? Bei der Wahl in die Landesregierung oder den Gemeindevorstand genügt nur das Quorum von Mitgliedern des Landtages bzw. Gemeinderates (`gesamt`: ihre Zahl), bei allen anderen Gegenständen
    die Wählergruppe mit rechtzeitigem Wahlvorschlag durch ihren zustellungsbevollmächtigten Vertreter (Satz 2); sieht die Wahlordnung keine Anmeldung vor (`keineAnmeldung`), richten sich Wählergruppen nach den besonderen Bestimmungen: `offen` (Satz 3).
    `keineAnmeldung` hat der Aufrufer zu bestimmen (bei Volksbegehren u. Ä. ohne Wahlvorschläge `true`).
    Der Wahlwerber, der die Aberkennung seiner Wählbarkeit behauptet, ist stets berechtigt (Satz 4). Mitglieder bei den übrigen Gegenständen regelt Abs 2 nicht: `offen`.
    @key p67/abs2/satz2, p67/abs2/satz3, p67/abs2/satz4 -/
def anfechtungsberechtigt (g : Gegenstand) (a : Anfechtender) (gesamt : Nat) (keineAnmeldung : Bool) : Wertung :=
  match a with
  | .wahlwerber true => .ja
  | .wahlwerber false => .offen
  | .mitglieder n =>
      match g with
      | .landesregierung => Wertung.ofBool (quorum gesamt n)
      | .gemeindevorstand => Wertung.ofBool (quorum gesamt n)
      | _ => .offen
  | .waehlergruppe vorschlag bevollmaechtigter =>
      match g with
      | .landesregierung => .nein
      | .gemeindevorstand => .nein
      | _ => if keineAnmeldung then .offen else Wertung.ofBool (vorschlag && bevollmaechtigter)

/-- Berechtigung bei der Landesregierung und beim Gemeindevorstand nach Quorum: 40 Mitglieder, vier ja, drei nein. -/
theorem berechtigung_quorum :
    anfechtungsberechtigt .landesregierung (.mitglieder 4) 40 false = .ja ∧ anfechtungsberechtigt .landesregierung (.mitglieder 3) 40 false = .nein ∧
    anfechtungsberechtigt .gemeindevorstand (.mitglieder 2) 11 false = .ja ∧ anfechtungsberechtigt .gemeindevorstand (.mitglieder 1) 11 false = .nein ∧
    anfechtungsberechtigt .allgemeinerVertretungskoerper (.mitglieder 5) 40 false = .offen ∧
    anfechtungsberechtigt .landesregierung (.mitglieder 1) 10 false = .nein ∧ anfechtungsberechtigt .gemeindevorstand (.mitglieder 1) 10 false = .nein ∧
    anfechtungsberechtigt .landesregierung (.mitglieder 2) 10 false = .ja := by
  decide

/-- Berechtigung der Wählergruppen: beide Voraussetzungen ja; fehlt eine, nein; sieht die Wahlordnung keine Anmeldung vor, offen; bei Landesregierung und Gemeindevorstand nein. -/
theorem berechtigung_waehlergruppe :
    anfechtungsberechtigt .bundespraesident (.waehlergruppe true true) 0 false = .ja ∧
    anfechtungsberechtigt .bundespraesident (.waehlergruppe false true) 0 false = .nein ∧
    anfechtungsberechtigt .bundespraesident (.waehlergruppe true false) 0 false = .nein ∧
    anfechtungsberechtigt .volksbegehren (.waehlergruppe true true) 0 true = .offen ∧
    anfechtungsberechtigt .landesregierung (.waehlergruppe true true) 40 false = .nein ∧
    anfechtungsberechtigt .gemeindevorstand (.waehlergruppe true true) 40 false = .nein := by
  decide

/-- Der Wahlwerber mit behaupteter Aberkennung der Wählbarkeit ist bei jedem Gegenstand berechtigt; ohne diese Behauptung regelt Satz 4 nichts. -/
theorem berechtigung_wahlwerber (g : Gegenstand) (gesamt : Nat) (k : Bool) :
    anfechtungsberechtigt g (.wahlwerber true) gesamt k = .ja ∧ anfechtungsberechtigt g (.wahlwerber false) gesamt k = .offen := by
  constructor <;> rfl

/-! ## Abs 3: aufschiebende Wirkung -/

/-- Ist der auf die Rechtswidrigkeit eines Bescheides oder einer Entscheidung einer Verwaltungsbehörde oder eines Erkenntnisses oder Beschlusses eines Verwaltungsgerichtes gegründeten Wahlanfechtung auf Antrag die aufschiebende Wirkung zuzuerkennen? Nach der sinngemäßen Anwendung
    des § 85 Abs 2 erster Satz VfGG, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und nach Abwägung ein unverhältnismäßiger Nachteil droht: Kleene-Und der beiden Wertungen (ein feststehendes `nein` einer Seite schlägt eine offene andere).
    Ohne Antrag der anfechtenden Partei ist sie nicht zuzuerkennen (`nein`); bei einer Anfechtung, die nicht auf einen Bescheid gegründet ist, regelt Abs 3 nichts (`offen`).
    @key p67/abs3/satz1 -/
def aufschiebendeWirkungZuzuerkennen (antragGestellt gegruendetAufBescheid : Bool) (zwingendesInteresseEntgegen unverhaeltnismaessigerNachteil : Wertung) : Wertung :=
  if !antragGestellt then .nein
  else if !gegruendetAufBescheid then .offen
  else Wertung.und (Wertung.nicht zwingendesInteresseEntgegen) unverhaeltnismaessigerNachteil

/-- Alle Zweige: ohne Antrag `nein`, ohne Bescheid `offen`, beide Wertungen günstig `ja`, ein zwingendes Interesse oder kein Nachteil `nein` (schlägt Offenes), sonst offen. -/
theorem aufschiebende_wirkung_beispiele :
    aufschiebendeWirkungZuzuerkennen false true .nein .ja = .nein ∧ aufschiebendeWirkungZuzuerkennen true false .nein .ja = .offen ∧
    aufschiebendeWirkungZuzuerkennen true true .nein .ja = .ja ∧ aufschiebendeWirkungZuzuerkennen true true .ja .ja = .nein ∧
    aufschiebendeWirkungZuzuerkennen true true .nein .nein = .nein ∧ aufschiebendeWirkungZuzuerkennen true true .ja .offen = .nein ∧
    aufschiebendeWirkungZuzuerkennen true true .offen .nein = .nein ∧ aufschiebendeWirkungZuzuerkennen true true .offen .ja = .offen ∧
    aufschiebendeWirkungZuzuerkennen true true .nein .offen = .offen := by
  decide

/-! ## Abs 4: Wählerevidenzen -/

/-- Die Bestimmungen des Abschnitts über Wahlanfechtungen, die auf die Rechtswidrigkeit eines Bescheides oder einer Entscheidung einer Verwaltungsbehörde oder eines Erkenntnisses oder Beschlusses eines Verwaltungsgerichtes gegründet werden, sind auf das Verfahren über die Aufnahme in
    Wählerevidenzen und die Streichung aus ihnen sinngemäß anzuwenden (`ja`); sonst regelt Abs 4 nichts (`offen`).
    @key p67/abs4 -/
def bescheidbezogeneBestimmungenSinngemaess (verfahrenUeberAufnahmeOderStreichungWaehlerevidenz : Bool) : Wertung :=
  if verfahrenUeberAufnahmeOderStreichungWaehlerevidenz then .ja else .offen

/-- Beide Seiten. -/
theorem waehlerevidenz_beispiele :
    bescheidbezogeneBestimmungenSinngemaess true = .ja ∧ bescheidbezogeneBestimmungenSinngemaess false = .offen := by
  decide

end AustrianLawLean.VfGG.WahlanfechtungVfGH
