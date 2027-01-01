import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Werk
import AustrianLawLean.UrhG.Plattformen

/-!
# Urheberrecht: Vortrag, Aufführung, Vorführung, Zurverfügungstellung, Online-Dienste, große Plattformen (§§ 18 bis 18c UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 18 (`NOR40241390`), § 18a (`NOR40041611`),
§ 18b (`NOR40241395`), § 18c (`NOR40241396`).

Historisch: § 18 (`NOR40041610`), in Kraft vom 1. Juli 2003 bis 31. Dezember 2021.

Ergänzend gelesen: § 116 Abs 13 und 15.

Zitate:
* **§ 18 Abs 1 UrhG:** „Der Urheber hat das ausschließliche Recht, ein Sprachwerk öffentlich vorzutragen oder aufzuführen, ein Werk der im § 2, Z 2, bezeichneten
  Art, ein Werk der Tonkunst oder ein Filmwerk öffentlich aufzuführen und ein Werk der bildenden Künste durch optische Einrichtung öffentlich vorzuführen.“
* **§ 18 Abs 3 Satz 2 und 3 UrhG:** „Verwertungen, die dem Vortrags-, Aufführungs- oder Vorführungsrecht unterliegen, unterliegen nicht dem Senderecht und
  umgekehrt. Die durch dieselbe Person innerhalb der von ihr betriebenen Einrichtung erfolgende Zuleitung von Rundfunkprogrammen zum Zweck der öffentlichen
  Wiedergabe ist Teil der öffentlichen Wiedergabe und unterliegt nicht dem Senderecht.“
* **§ 18a Abs 1 UrhG:** „Der Urheber hat das ausschließliche Recht, das Werk der Öffentlichkeit drahtgebunden oder drahtlos in einer Weise zur Verfügung zu
  stellen, dass es Mitgliedern der Öffentlichkeit von Orten und zu Zeiten ihrer Wahl zugänglich ist.“
* **§ 18c Satz 3 UrhG:** „wenn dieser auf dem Markt für Online-Inhalte eine wichtige Rolle spielt, indem er mit Online-Inhaltediensten wie beispielsweise Audio- und
  Video-Streamingdiensten um dieselben Zielgruppen konkurriert“.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §18" --gericht Justiz` (38 Rechtssätze, zehn geladen), § 18a (7), §§ 18b, 18c (keine). 4 Ob 105/11m und 4 Ob 61/16y im Volltext
gelesen, OLG Wien 5 R 50/26y (16. Juni 2026) in den tragenden Absätzen; die übrigen als Rechtssatz. Dazu die Urteile des EuGH C-466/12 (Svensson), C-160/15
(GS Media), C-161/17 (Renckhoff, Tenor) und C-392/19 (VG Bild-Kunst).

* **RS0077202** (4 Ob 315/71), **RS0077576** (4 Ob 390/78), **RS0077597** (4 Ob 326/79): Öffentlich ist eine Aufführung, die nicht von vornherein auf einen in sich
  geschlossenen Kreis abgestimmt ist; in Grenzfällen entscheiden Teilnehmerzahl, persönliche Beziehungen und Zweck, auch wirtschaftliche Ziele (Wertung
  `oeffentlich`).
* **4 Ob 105/11m** (**RS0127295**): Wer auf rechtmäßig ins Internet gestellte Inhalte verlinkt, ohne technische Schutzmaßnahmen gegen unkontrollierten öffentlichen
  Zugang zu umgehen, greift nicht in § 18a ein.
* **EuGH C-466/12** (Svensson): Links auf frei zugängliche Werke sind keine öffentliche Wiedergabe; erlaubt ein Link, Beschränkungen zu umgehen, ist es eine.
* **EuGH C-392/19** (VG Bild-Kunst): Einbetten mit Framing-Technik von Werken, die mit Erlaubnis frei zugänglich sind, ist eine öffentliche Wiedergabe, wenn es
  Schutzmaßnahmen gegen Framing umgeht; ohne solche Maßnahmen erreicht es kein neues Publikum.
* **EuGH C-160/15** (GS Media): Bei Werken, die ohne Erlaubnis frei zugänglich sind, kommt es darauf an, ob die Person wusste oder wissen musste, dass die
  Veröffentlichung unerlaubt ist; bei Gewinnabsicht wird das widerlegbar vermutet. OLG Wien 5 R 50/26y wendet das auf einen verlinkten und gerahmten Film an.
* **EuGH C-161/17** (Renckhoff): Ein Foto, das mit Zustimmung ohne Sperre auf einer anderen Website steht, auf die eigene Website zu stellen, ist eine neue
  öffentliche Wiedergabe.
* **RS0121495** (4 Ob 178/06i): Wer unbefugt Werke in einen Internetauftritt zum Abruf eingliedert, verstößt gegen § 18a.
* **4 Ob 61/16y**: Das Recht nach § 18a ist nicht auf Werkarten beschränkt.

## Geltung

§ 18 Abs 3 Satz 2 bis 4 und §§ 18b, 18c gelten seit 1. Jänner 2022 (§ 116 Abs 13). § 18b ist auf Verträge, die vor dem 7. Juni 2021 geschlossen wurden, erst ab
dem 7. Juni 2023 anzuwenden (§ 116 Abs 15).

## Nicht modelliert

* @nicht-modelliert 10001848/p18/abs3/satz4: Erstreckung auf Leistungsschutzberechtigte „unbeschadet der jeweiligen Ausgestaltung“.
* @nicht-modelliert 10001848/p18a/abs2: Begriffsbestimmung ohne eigene Rechtsfolge.
* @nicht-modelliert 10001848/p18b/abs2/satz1: Einleitungssatz; die Programmarten sind Eingabe von `nurImSitzstaat`.
* @nicht-modelliert 10001848/p18b/abs3/satz1: Bemessung der Vergütung, Abwägung aller Aspekte.
* @nicht-modelliert 10001848/p18b/abs3/satz2: Erlaubte Berechnungsgrundlage, keine Rechtsfolge.
* @nicht-modelliert 10001848/p18b/abs4: Vertragsfreiheit.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1), der Schutz läuft (§§ 60 ff) und keine freie Werknutzung (§§ 41 ff) und keine
  Einwilligung greift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18–18c UrhG, OGH RS0127295, RS0077202, EuGH C-160/15, C-392/19 | `urhg_radio_im_lokal`, `urhg_link_auf_rechtmaessig_eingestelltes`, `urhg_enzyklopaedie_keine_plattform`

namespace AustrianLawLean.UrhG.Wiedergabe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.UrhG.Werk (Werkart)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

/-! ## § 18: Vortrag, Aufführung, Vorführung -/

/-- Wie ein Werk öffentlich wiedergegeben wird. -/
inductive Form where
  | vortragen
  | auffuehren
  /-- Vorführen durch optische Einrichtung. -/
  | optischVorfuehren
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Passt die Form zur Werkart? Wissenschaftliche Darstellungen (§ 2 Z 3) nennt Abs 1 nicht. -/
def formPasst : Werkart → Form → Bool
  | .sprachwerk, .vortragen => true
  | .sprachwerk, .auffuehren => true
  | .buehnenwerk, .auffuehren => true
  | .tonwerk, .auffuehren => true
  | .filmwerk, .auffuehren => true
  | .lichtbildwerk, .optischVorfuehren => true
  | .baukunst, .optischVorfuehren => true
  | .angewandteKunst, .optischVorfuehren => true
  | .bildendesWerk, .optischVorfuehren => true
  | _, _ => false

/-- § 18 Abs 1 und 2: Fällt die Wiedergabe unter das Vortrags-, Aufführungs- oder Vorführungsrecht? Ob sie unmittelbar oder mit Bild- oder Schallträgern geschieht
    , ist gleich. `nein` heißt: nicht nach § 18.
    @key 10001848/p18/abs1
    @key 10001848/p18/abs2 -/
def wiedergabeVorbehalten (a : Werkart) (f : Form) (oeffentlich : Wertung) (_mitTraeger : Bool) : Wertung :=
  if formPasst a f then oeffentlich else nein

theorem urhg_mit_oder_ohne_traeger (a : Werkart) (f : Form) (o : Wertung) : wiedergabeVorbehalten a f o true = wiedergabeVorbehalten a f o false := rfl

theorem urhg_form_beispiele :
    wiedergabeVorbehalten .sprachwerk .vortragen ja false = ja ∧ wiedergabeVorbehalten .sprachwerk .auffuehren ja false = ja ∧
    wiedergabeVorbehalten .buehnenwerk .auffuehren ja false = ja ∧ wiedergabeVorbehalten .tonwerk .auffuehren ja true = ja ∧
    wiedergabeVorbehalten .filmwerk .auffuehren ja true = ja ∧ wiedergabeVorbehalten .lichtbildwerk .optischVorfuehren ja true = ja ∧
    wiedergabeVorbehalten .baukunst .optischVorfuehren ja true = ja ∧ wiedergabeVorbehalten .angewandteKunst .optischVorfuehren ja true = ja ∧
    wiedergabeVorbehalten .bildendesWerk .optischVorfuehren ja true = ja ∧ wiedergabeVorbehalten .wissenschaftlicheDarstellung .vortragen ja true = nein ∧
    wiedergabeVorbehalten .tonwerk .vortragen ja true = nein ∧ wiedergabeVorbehalten .tonwerk .auffuehren nein true = nein ∧
    wiedergabeVorbehalten .tonwerk .auffuehren offen true = offen := by decide

/-- Wiedergaben im Sinn des § 18 Abs 3. -/
inductive Wiedergabehandlung where
  /-- Satz 1: Sendung oder Abrufinhalt wird mit Lautsprecher oder Gerät öffentlich wiedergegeben, etwa Radio im Lokal. -/
  | sendungOderAbrufWiedergeben
  /-- Satz 1: Übertragung einer Aufführung an einen anderen Ort als den, wo sie stattfindet. -/
  | uebertragungAusserhalbDesOrts
  /-- Satz 3: Dieselbe Person leitet in ihrer Einrichtung Rundfunkprogramme zur öffentlichen Wiedergabe zu. -/
  | zuleitungInEigenerEinrichtung
  deriving DecidableEq, Repr

/-- Welches Recht. -/
inductive Recht where
  | vortragsAuffuehrungsVorfuehrungsrecht
  /-- Satz 2 und 3: nicht das Senderecht, sondern Teil der Wiedergabe. -/
  | teilDerWiedergabeNichtSendung
  | keinsDieserRechte
  | offen
  deriving DecidableEq, Repr

/-- § 18 Abs 3 Satz 1 bis 3: Zuordnung bei öffentlicher Wiedergabe. Die Zuleitung in der eigenen Einrichtung ist seit 2022 geregelt.
    @key 10001848/p18/abs3/satz1
    @key 10001848/p18/abs3/satz2
    @key 10001848/p18/abs3/satz3 -/
def rechtBeiWiedergabe (tag : Datum) (h : Wiedergabehandlung) (oeffentlich : Wertung) : Recht :=
  match oeffentlich with
  | .nein => .keinsDieserRechte
  | .offen => .offen
  | .ja =>
    match h with
    | .sendungOderAbrufWiedergeben | .uebertragungAusserhalbDesOrts => .vortragsAuffuehrungsVorfuehrungsrecht
    | .zuleitungInEigenerEinrichtung =>
      if tag.toTag < (Datum.mk 2022 1 1).toTag then .offen else .teilDerWiedergabeNichtSendung

theorem urhg_radio_im_lokal :
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .sendungOderAbrufWiedergeben ja = .vortragsAuffuehrungsVorfuehrungsrecht := by decide +kernel

theorem urhg_wiedergabe_abs3_beispiele :
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .uebertragungAusserhalbDesOrts ja = .vortragsAuffuehrungsVorfuehrungsrecht ∧
    rechtBeiWiedergabe ⟨2022, 1, 1⟩ .zuleitungInEigenerEinrichtung ja = .teilDerWiedergabeNichtSendung ∧
    rechtBeiWiedergabe ⟨2021, 12, 31⟩ .zuleitungInEigenerEinrichtung ja = .offen ∧
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .sendungOderAbrufWiedergeben nein = .keinsDieserRechte ∧
    rechtBeiWiedergabe ⟨2027, 1, 1⟩ .sendungOderAbrufWiedergeben offen = .offen := by decide +kernel

/-! ## § 18a: Zurverfügungstellen und Links -/

/-- § 18a Abs 1: Zurverfügungstellen an die Öffentlichkeit, sodass Ort und Zeit des Abrufs wählbar sind (das Internet).
    @key 10001848/p18a/abs1 -/
def zurverfuegungstellungVorbehalten (geschuetzt schutzLaeuft oeffentlich ortUndZeitWaehlbar : Wertung) : Wertung :=
  und geschuetzt (und schutzLaeuft (und oeffentlich ortUndZeitWaehlbar))

theorem urhg_zurverfuegungstellung_beispiele :
    zurverfuegungstellungVorbehalten ja ja ja ja = ja ∧ zurverfuegungstellungVorbehalten nein ja ja ja = nein ∧ zurverfuegungstellungVorbehalten ja nein ja ja = nein ∧
    zurverfuegungstellungVorbehalten ja ja nein ja = nein ∧ zurverfuegungstellungVorbehalten ja ja ja nein = nein ∧ zurverfuegungstellungVorbehalten ja ja ja offen = offen := by decide

/-- RS0127295 mit EuGH C-466/12, C-160/15 und C-392/19: Greift ein Link oder ein Einbetten (Framing) in das Recht nach § 18a ein? `mitErlaubnisFreiZugaenglich`:
    der verlinkte Inhalt steht mit Erlaubnis frei im Internet; `umgehtSchutzmassnahmen`: Umgehung einer Maßnahme gegen den Zugang oder gegen das Framing;
    `kannteOderMussteKennen`: die Person wusste oder musste wissen, dass der Inhalt ohne Erlaubnis dort steht (erwiesen); `gewinnabsicht`, `vermutungWiderlegt`:
    bei Gewinnabsicht wird die Kenntnis vermutet, bis die Vermutung widerlegt ist. -/
def linkGreiftEin (mitErlaubnisFreiZugaenglich umgehtSchutzmassnahmen kannteOderMussteKennen gewinnabsicht vermutungWiderlegt : Wertung) : Wertung :=
  oder umgehtSchutzmassnahmen (und (nicht mitErlaubnisFreiZugaenglich) (oder kannteOderMussteKennen (und gewinnabsicht (nicht vermutungWiderlegt))))

/-- Link oder Framing ohne Umgehung auf mit Erlaubnis frei Zugängliches: kein Eingriff. -/
theorem urhg_link_auf_rechtmaessig_eingestelltes (k g w : Wertung) : linkGreiftEin ja nein k g w = nein := by
  cases k <;> cases g <;> cases w <;> rfl

/-- Wer eine Sperre umgeht, greift ein, auch wenn der Inhalt mit Erlaubnis eingestellt ist. -/
theorem urhg_link_mit_umgehung (m k g w : Wertung) : linkGreiftEin m ja k g w = ja := by
  cases m <;> cases k <;> cases g <;> cases w <;> rfl

theorem urhg_link_beispiele :
    linkGreiftEin nein nein ja nein nein = ja ∧ linkGreiftEin nein nein nein nein nein = nein ∧ linkGreiftEin nein nein nein ja nein = ja ∧
    linkGreiftEin nein nein nein ja ja = nein ∧ linkGreiftEin nein nein ja ja ja = ja ∧ linkGreiftEin nein nein offen nein nein = offen ∧
    linkGreiftEin nein nein nein offen nein = offen ∧ linkGreiftEin offen nein ja nein nein = offen ∧ linkGreiftEin offen nein nein nein nein = nein ∧
    linkGreiftEin ja offen nein nein nein = offen ∧ linkGreiftEin nein offen ja nein nein = ja := by decide

/-! ## § 18b: Ergänzende Online-Dienste -/

inductive Programm where
  | hoerfunk
  | fernsehNachrichtenOderAktuelles
  | fernsehVollEigenproduziert
  | fernsehSonstiges
  deriving DecidableEq, Repr

/-- § 18b Abs 1, 2 und 5: Findet die Verwertung nur in dem Staat der Hauptniederlassung des Rundfunkunternehmers statt? `vertragstag`: Tag eines Vertrags über den Dienst
    (`none`: kein Vertrag). `nein` heißt: nicht auf Grund dieser Bestimmung.
    @key 10001848/p18b/abs1/satz1
    @key 10001848/p18b/abs1/satz2
    @key 10001848/p18b/abs2/z1
    @key 10001848/p18b/abs2/z2
    @key 10001848/p18b/abs5
    * @key 10001848/p116/abs15 -/
def nurImSitzstaat (tag : Datum) (vertragstag : Option Datum) (ergaenzend bezogenUndUntergeordnet sitzImEwr : Wertung) (p : Programm) (sport : Bool) : Wertung :=
  let altvertrag := match vertragstag with
    | some v => decide (v.toTag < (Datum.mk 2021 6 7).toTag) && decide (tag.toTag < (Datum.mk 2023 6 7).toTag)
    | none => false
  if tag.toTag < (Datum.mk 2022 1 1).toTag || altvertrag then nein
  else
    match p with
    | .fernsehSonstiges => nein
    | .hoerfunk => und ergaenzend (und bezogenUndUntergeordnet sitzImEwr)
    | .fernsehNachrichtenOderAktuelles | .fernsehVollEigenproduziert =>
      if sport then nein else und ergaenzend (und bezogenUndUntergeordnet sitzImEwr)

theorem urhg_online_dienst_beispiele :
    nurImSitzstaat ⟨2027, 1, 1⟩ none ja ja ja .hoerfunk true = ja ∧ nurImSitzstaat ⟨2027, 1, 1⟩ none ja ja ja .fernsehNachrichtenOderAktuelles false = ja ∧
    nurImSitzstaat ⟨2027, 1, 1⟩ none ja ja ja .fernsehVollEigenproduziert false = ja ∧ nurImSitzstaat ⟨2027, 1, 1⟩ none ja ja ja .fernsehVollEigenproduziert true = nein ∧
    nurImSitzstaat ⟨2027, 1, 1⟩ none ja ja ja .fernsehSonstiges false = nein ∧ nurImSitzstaat ⟨2027, 1, 1⟩ none nein ja ja .hoerfunk false = nein ∧
    nurImSitzstaat ⟨2027, 1, 1⟩ none ja nein ja .hoerfunk false = nein ∧ nurImSitzstaat ⟨2027, 1, 1⟩ none ja ja nein .hoerfunk false = nein ∧
    nurImSitzstaat ⟨2027, 1, 1⟩ none ja offen ja .hoerfunk false = offen ∧ nurImSitzstaat ⟨2021, 12, 31⟩ none ja ja ja .hoerfunk false = nein ∧
    nurImSitzstaat ⟨2023, 6, 6⟩ (some ⟨2021, 6, 6⟩) ja ja ja .hoerfunk false = nein ∧ nurImSitzstaat ⟨2023, 6, 7⟩ (some ⟨2021, 6, 6⟩) ja ja ja .hoerfunk false = ja ∧
    nurImSitzstaat ⟨2022, 1, 1⟩ (some ⟨2021, 6, 7⟩) ja ja ja .hoerfunk false = ja ∧
    nurImSitzstaat ⟨2027, 1, 1⟩ none nein ja ja .fernsehNachrichtenOderAktuelles false = nein ∧ nurImSitzstaat ⟨2027, 1, 1⟩ none ja nein ja .fernsehNachrichtenOderAktuelles false = nein ∧ nurImSitzstaat ⟨2022, 1, 1⟩ none ja ja ja .hoerfunk false = ja := by decide +kernel

/-! ## § 18c: große Online-Plattformen -/

/-- Welcher Dienst (§ 18c Satz 4 nimmt bestimmte Arten aus). -/
inductive Diensteart where
  | sonstiger
  | nichtGewinnorientierteEnzyklopaedie
  | nichtGewinnorientiertesRepositorium
  | openSourcePlattform
  | elektronischerKommunikationsdienst
  | onlineMarktplatz
  | cloudZwischenUnternehmen
  | cloudFuerEigengebrauch
  deriving DecidableEq, Repr

/-- § 18c Satz 3 und 4: Anbieter einer großen Online-Plattform. Das Ergebnis passt als Eingabe zu `AustrianLawLean.UrhG.Plattformen`.
    @key 10001848/p18c/t1/satz3
    @key 10001848/p18c/t1/satz4 -/
def grossePlattform (d : Diensteart) (informationsgesellschaftsdienst wichtigeRolle hauptzweckNutzerUploads organisiertUndBeworbenFuerGewinn : Wertung) : Wertung :=
  match d with
  | .sonstiger => und informationsgesellschaftsdienst (und wichtigeRolle (und hauptzweckNutzerUploads organisiertUndBeworbenFuerGewinn))
  | _ => nein

theorem urhg_enzyklopaedie_keine_plattform (a b c e : Wertung) : grossePlattform .nichtGewinnorientierteEnzyklopaedie a b c e = nein := rfl

theorem urhg_plattform_beispiele :
    grossePlattform .sonstiger ja ja ja ja = ja ∧ grossePlattform .sonstiger nein ja ja ja = nein ∧ grossePlattform .sonstiger ja nein ja ja = nein ∧
    grossePlattform .sonstiger ja ja nein ja = nein ∧ grossePlattform .sonstiger ja ja ja nein = nein ∧ grossePlattform .sonstiger ja offen ja ja = offen ∧
    grossePlattform .nichtGewinnorientiertesRepositorium ja ja ja ja = nein ∧ grossePlattform .openSourcePlattform ja ja ja ja = nein ∧
    grossePlattform .elektronischerKommunikationsdienst ja ja ja ja = nein ∧ grossePlattform .onlineMarktplatz ja ja ja ja = nein ∧
    grossePlattform .cloudZwischenUnternehmen ja ja ja ja = nein ∧ grossePlattform .cloudFuerEigengebrauch ja ja ja ja = nein := by decide

/-- § 18c Satz 1 und 2: Nimmt der Anbieter eine Sendung bzw. Zurverfügungstellung vor (und muss die Erlaubnis einholen)? Seit 2022.
    `voraussetzungen`: die des § 17 Abs 1 und 2 und des § 18a, Zugang zu von Nutzern hochgeladenen geschützten Werken.
    @key 10001848/p18c/t1/satz1
    @key 10001848/p18c/t1/satz2 -/
def plattformNimmtNutzungVor (tag : Datum) (grosse zugangZuHochgeladenenWerken voraussetzungen : Wertung) : Wertung :=
  if tag.toTag < (Datum.mk 2022 1 1).toTag then offen
  else und grosse (und zugangZuHochgeladenenWerken voraussetzungen)

theorem urhg_nutzung_beispiele :
    plattformNimmtNutzungVor ⟨2027, 1, 1⟩ ja ja ja = ja ∧ plattformNimmtNutzungVor ⟨2027, 1, 1⟩ nein ja ja = nein ∧ plattformNimmtNutzungVor ⟨2027, 1, 1⟩ ja nein ja = nein ∧
    plattformNimmtNutzungVor ⟨2027, 1, 1⟩ ja ja nein = nein ∧ plattformNimmtNutzungVor ⟨2022, 1, 1⟩ ja ja ja = ja ∧ plattformNimmtNutzungVor ⟨2021, 12, 31⟩ ja ja ja = offen := by
  decide +kernel

/-- Ein YouTube-artiger Dienst braucht die Erlaubnis (§§ 18c, 89a Abs 1 Satz 1). -/
theorem urhg_erlaubnis_ueber_plattformen :
    Plattformen.erlaubnisEinzuholen (grossePlattform .sonstiger ja ja ja ja) (plattformNimmtNutzungVor ⟨2027, 1, 1⟩ ja ja ja) = .besteht ∧
    Plattformen.erlaubnisEinzuholen (grossePlattform .onlineMarktplatz ja ja ja ja) ja = .nichtAusDieser := by decide +kernel

end AustrianLawLean.UrhG.Wiedergabe
