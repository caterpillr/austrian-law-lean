import AustrianLawLean.Grundlagen.Datum
/-!
# Gesellschaft bürgerlichen Rechts (§§ 1175, 1176, 1189 bis 1191, 1197, 1199, 1202 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 1175 (`NOR40165222`), § 1176 (`NOR40165223`),
§ 1189 (`NOR40165236`), § 1190 (`NOR40165237`), § 1191 (`NOR40165238`), § 1197 (`NOR40165243`),
§ 1199 (`NOR40165245`), § 1202 (`NOR40165248`).

Zitate:
* **§ 1175 Abs 1 und 2 ABGB:** „(1) Schließen sich zwei oder mehrere Personen durch einen Vertrag zusammen,
  um durch eine bestimmte Tätigkeit einen gemeinsamen Zweck zu verfolgen, so bilden sie eine
  Gesellschaft. Sofern sie keine andere Gesellschaftsform wählen, bilden sie eine Gesellschaft
  bürgerlichen Rechts im Sinn dieses Hauptstücks. (2) Die Gesellschaft bürgerlichen Rechts ist nicht
  rechtsfähig.“
* **§ 1176 ABGB:** „(1) Die Gesellschafter können die Gesellschaft auf ihr Verhältnis untereinander
  beschränken (Innengesellschaft) oder gemeinschaftlich im Rechtsverkehr auftreten (Außengesellschaft).
  Ist der Gegenstand der Gesellschaft der Betrieb eines Unternehmens oder führen die Gesellschafter
  einen gemeinsamen Gesellschaftsnamen (§ 1177), so wird vermutet, dass die Gesellschafter eine
  Außengesellschaft vereinbaren wollten. (2) Haben die Gesellschafter in den Fällen des Abs. 1 zweiter
  Satz eine Außengesellschaft vertraglich ausgeschlossen, so kann dieser Umstand einem Dritten nur
  entgegengehalten werden, wenn dieser wusste oder hätte wissen müssen, dass es sich bloß um eine
  Innengesellschaft handelt.“
* **§ 1189 Abs 1 und 2 ABGB:** „(1) Zur Führung der Geschäfte der Gesellschaft sind alle Gesellschafter
  berechtigt und verpflichtet. (2) Überträgt der Gesellschaftsvertrag die Geschäftsführung einem
  einzelnen Gesellschafter oder mehreren Gesellschaftern, so sind die übrigen Gesellschafter von der
  Geschäftsführung ausgeschlossen.“
* **§ 1190 Abs 1 und 2 ABGB:** „(1) Steht die Geschäftsführung allen oder mehreren Gesellschaftern zu, so
  ist im Rahmen der gewöhnlichen Geschäfte jeder von ihnen allein zu handeln berechtigt; widerspricht
  jedoch ein anderer geschäftsführender Gesellschafter der Vornahme einer Handlung, so muss diese
  unterbleiben. (2) Ist im Gesellschaftsvertrag bestimmt, dass die Gesellschafter, denen die
  Geschäftsführung zusteht, nur zusammen handeln können, so bedarf es für jedes Geschäft der Zustimmung
  aller geschäftsführenden Gesellschafter, es sei denn, dass Gefahr im Verzug ist.“
* **§ 1191 Abs 1 und 2 ABGB:** „(1) Die Befugnis zur Geschäftsführung erstreckt sich auf alle
  Handlungen, die der gewöhnliche Geschäftsbetrieb der Gesellschaft mit sich bringt. (2) Zur Vornahme
  von Handlungen, die darüber hinausgehen (außergewöhnliche Geschäfte), ist ein einstimmiger Beschluss
  aller Gesellschafter erforderlich.“
* **§ 1197 Abs 2 Satz 1 und 2 ABGB:** „Bei einer unternehmerisch tätigen Außengesellschaft werden alle
  Gesellschafter aus dem Handeln eines Gesellschafters im Namen der Gesellschaft auch dann berechtigt
  und verpflichtet, wenn dieser Gesellschafter nicht, nicht allein oder nur beschränkt vertretungsbefugt
  war, der Dritte den Mangel der Vertretungsbefugnis aber weder kannte noch kennen musste. Dasselbe
  gilt für nicht unternehmerisch tätige Außengesellschaften, wenn sich die Gesellschafter als
  Unternehmer an der Gesellschaft beteiligen.“
* **§ 1199 ABGB:** „(1) Für gesellschaftsbezogene Verbindlichkeiten gegenüber Dritten haften die
  Gesellschafter als Gesamtschuldner, wenn mit diesen nichts anderes vereinbart ist. (2) Aus
  Rechtsgeschäften, die ein Gesellschafter auf Rechnung der Gesellschaft, aber im eigenen Namen
  abschließt, wird er allein dem Dritten gegenüber berechtigt und verpflichtet.“
* **§ 1202 ABGB:** „(1) Der eintretende Gesellschafter haftet nur insofern für vor seinem Eintritt
  begründete gesellschaftsbezogene Verbindlichkeiten, als er jenen gesellschaftsbezogenen
  Rechtsverhältnissen beitritt, auf denen die Verbindlichkeiten beruhen. (2) Der ausscheidende
  Gesellschafter haftet für gesellschaftsbezogene Verbindlichkeiten gegenüber Dritten, die vor seinem
  Ausscheiden aus der Gesellschaft begründet wurden, auch dann weiter, wenn er aus dem Rechtsverhältnis
  ausgeschieden ist (§ 1201 Abs. 3). Soweit der Dritte einer Entlassung des Ausscheidenden aus der
  Haftung nicht zustimmt, haftet dieser für die Verbindlichkeiten nur, soweit sie innerhalb von fünf
  Jahren nach seinem Ausscheiden fällig werden. Ansprüche daraus verjähren innerhalb der für die
  jeweilige Verbindlichkeit geltenden Verjährungsfrist, längstens jedoch innerhalb von drei Jahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "ABGB §1175" --gericht Justiz` (4. Dezember 2026). Zur Entstehung der Gesellschaft:

* **OGH RS0022210** (`ECLI:AT:OGH0002:1971:RS0022210`): »Der Vertrag über die Gründung einer Gesellschaft
  bürgerlichen Rechts kann ausdrücklich oder stillschweigend geschlossen werden. Er bedarf auch nicht
  der Schriftform, sondern er kann mündlich geschlossen werden; er setzt aber die Absicht der am
  Gesellschaftsvertrag beteiligten Personen voraus, einen solchen Vertrag zu schließen.« Im Modell der
  Parameter `vertrag`.
* **OGH RS0014571** (`ECLI:AT:OGH0002:1977:RS0014571`): Voraussetzung für die konkludente Begründung
  eines Gesellschaftsverhältnisses ist zunächst die Gemeinschaftlichkeit des Zweckes; das stillschweigende
  Zustandekommen kann weiters nur angenommen werden, wenn Umstände vorliegen, die keinen Zweifel
  aufkommen lassen, dass sich die Beteiligten über den Abschluss eines Gesellschaftsvertrages einig
  gewesen sind (der Rechtssatz betrifft Lebensgefährten; auf andere Personen ist es eine **Analogie**).
* **OGH RS0022118** (`ECLI:AT:OGH0002:1963:RS0022118`): »Das Vorliegen einer wenigstens losen
  Gemeinschaftsorganisation und eines Einwirkungsrechtes jedes Partners ist ein wesentliches
  Tatbestandsmerkmal einer Gesellschaft nach § 1175 ff ABGB.« Das Modell hat dafür keinen eigenen
  Parameter; es steckt in `vertrag` und `gemeinsamerZweck`.
* **OGH RS0110698** (`ECLI:AT:OGH0002:1998:RS0110698`): Ob schlüssig eine Erwerbsgesellschaft errichtet wurde, kann »immer nur nach den Umständen des Einzelfalles beurteilt werden«. Deshalb sind die
  Tatbestandsmerkmale hier Parameter.

## Befunde

* **Keine Gesellschaft von allein (`ohne_vertrag_keine_gesbr`):** Zwei Personen, die gemeinsam arbeiten
  und denselben Zweck verfolgen, bilden ohne Vertrag keine Gesellschaft. Der Vertrag kann aber auch
  stillschweigend geschlossen werden (OGH RS0022210); im Modell steckt das in `vertrag = true`
  (`zwei_freunde_websites`).
* **Nie rechtsfähig (`gesbr_nie_rechtsfaehig`):** Eine Gesellschaft bürgerlichen Rechts ist nie rechtsfähig;
  für andere Gesellschaftsformen sagt § 1175 Abs 2 nichts (Ergebnis `none`).
* **Außergewöhnliche Geschäfte einstimmig (`ausserordentlich_braucht_einstimmigkeit`):** Bei einem
  außergewöhnlichen Geschäft hilft weder ein fehlender Widerspruch noch Gefahr im Verzug; es braucht alle
  Gesellschafter. Ein gewöhnliches Geschäft stoppt der Widerspruch eines geschäftsführenden
  Gesellschafters (`widerspruch_stoppt_gewoehnliches`).
* **Fünf Jahre Nachhaftung (`nachhaftung_endet`, `nachhaftung_grenztage`):** Wer ausscheidet und nicht aus der
  Haftung entlassen wird, haftet nur für die Schulden, die bis zum fünften Jahrestag des Ausscheidens fällig
  werden; am Tag danach nicht mehr.

**Annahmen:** (1) „innerhalb von fünf Jahren“ endet am Tag, der dem Tag des Ausscheidens fünf Jahre später nach
Benennung entspricht (§ 902 Abs 2 ABGB); die Fälligkeit ist keine Handlung, ein freier Tag verschiebt nichts. (2) Die Tatbestandsmerkmale des § 1175 Abs 1 sind Parameter; ihre Würdigung im Einzelfall
bleibt dem Aufrufer (OGH RS0110698).

## Nicht modelliert

* Die Übertragung der Geschäftsführung auf einzelne Gesellschafter (§ 1189 Abs 2, die übrigen sind
  ausgeschlossen): Das Modell (`zulaessig`) nimmt an, dass der Handelnde zur Geschäftsführung berechtigt
  ist; die Pflichten nach § 1189 Abs 3 und 4 fehlen ebenso.
* Die Verjährung der Nachhaftung (§ 1202 Abs 2 Satz 3) und die Entlassung aus der Haftung im Einzelnen;
  Haftung des eintretenden Gesellschafters (§ 1202 Abs 1) nur als Parameter `beigetreten`.
* Gesellschaftsvermögen, Vermögensordnung und Rechte der Gesellschafter (§§ 1178, 1180, 1188, 1194),
  Gewinn und Verlust, Beiträge, Auflösung und Kündigung (§§ 1200 ff, 1203 bis 1205), Gesellschaftsname
  (§ 1177), Entziehung der Vertretungsmacht (§ 1198), Erwerbsgesellschaft nach altem Recht.
* Wie weit Gesellschafter für Verbindlichkeiten haften, die kein Außenverhältnis haben (Innengesellschaft).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1175, 1176, 1189 bis 1191, 1197, 1199, 1202 ABGB, OGH RS0022210, RS0014571 | `ohne_vertrag_keine_gesbr`, `gesbr_nie_rechtsfaehig`, `ausserordentlich_braucht_einstimmigkeit`, `nachhaftung_grenztage`

namespace AustrianLawLean.ABGB.Gesellschaft

open AustrianLawLean.Grundlagen (Datum)

/-- Einstufung eines Zusammenschlusses nach § 1175 ABGB. -/
inductive Einstufung where
  /-- Gesellschaft bürgerlichen Rechts (§ 1175 Abs 1 Satz 2). -/
  | gesbr
  /-- Eine Gesellschaft, aber eine andere Form wurde gewählt (§ 1175 Abs 1 Satz 2). -/
  | andereGesellschaft
  /-- Der Tatbestand des § 1175 Abs 1 Satz 1 ist nach den Angaben nicht erfüllt: keine Gesellschaft. -/
  | keineGesellschaft
  deriving DecidableEq, Repr

/-- Sachverhalt eines Zusammenschlusses. Standardwerte sind „nicht gegeben“. -/
structure Sachverhalt where
  /-- Zahl der beteiligten Personen (§ 1175 Abs 1: zwei oder mehrere). -/
  personen : Nat
  /-- Es besteht ein Vertrag, auch stillschweigend, mit Absicht der Beteiligten, einen
      Gesellschaftsvertrag zu schließen (OGH RS0022210). -/
  vertrag : Bool := false
  /-- Gemeinsamer Zweck (§ 1175 Abs 1; OGH RS0014571). -/
  gemeinsamerZweck : Bool := false
  /-- Verfolgung des Zwecks durch eine bestimmte Tätigkeit (§ 1175 Abs 1). -/
  bestimmteTaetigkeit : Bool := false
  /-- Die Beteiligten haben eine andere Gesellschaftsform gewählt (§ 1175 Abs 1 Satz 2). -/
  andereFormGewaehlt : Bool := false
  deriving DecidableEq, Repr

/-- § 1175 Abs 1: Wer sich zu zweit oder mehr durch Vertrag zusammenschließt, um durch eine bestimmte
    Tätigkeit einen gemeinsamen Zweck zu verfolgen, bildet eine Gesellschaft, und zwar eine
    Gesellschaft bürgerlichen Rechts, wenn keine andere Form gewählt wird. -/
def einstufung (s : Sachverhalt) : Einstufung :=
  if 2 ≤ s.personen && s.vertrag && s.gemeinsamerZweck && s.bestimmteTaetigkeit then
    if s.andereFormGewaehlt then .andereGesellschaft else .gesbr
  else .keineGesellschaft

/-- § 1175 Abs 2: Die Gesellschaft bürgerlichen Rechts ist nicht rechtsfähig. Für die übrigen
    Einstufungen trifft die Norm keine Aussage: `none` („weiß das Modell nicht“). -/
def rechtsfaehig : Einstufung → Option Bool
  | .gesbr => some false
  | .andereGesellschaft => none
  | .keineGesellschaft => none

/-- § 1176 Abs 1 Satz 2: Ist der Gegenstand der Gesellschaft der Betrieb eines Unternehmens oder führen
    die Gesellschafter einen gemeinsamen Gesellschaftsnamen, wird eine Außengesellschaft vermutet. -/
def aussenVermutet (unternehmen gemeinsamerName : Bool) : Bool := unternehmen || gemeinsamerName

/-- § 1176 Abs 2: Haben die Gesellschafter in einem Vermutungsfall (Abs 1 Satz 2) eine Außengesellschaft
    vertraglich ausgeschlossen, kann das einem Dritten nur entgegengehalten werden, wenn er wusste oder
    wissen musste, dass es bloß eine Innengesellschaft ist. Außerhalb der Vermutungsfälle gilt die
    Beschränkung auf das Innenverhältnis ohne diese Einschränkung. -/
def innenEntgegenhaltbar (vertraglichInnen vermutet dritterWussteOderMusste : Bool) : Bool :=
  vertraglichInnen && (!vermutet || dritterWussteOderMusste)

/-- Die Lage bei einer geplanten Geschäftsführungshandlung. -/
structure Beschlusslage where
  /-- Die Handlung geht über den gewöhnlichen Geschäftsbetrieb hinaus (§ 1191 Abs 2). -/
  ausserordentlich : Bool := false
  /-- Ein anderer geschäftsführender Gesellschafter widerspricht (§ 1190 Abs 1). -/
  widerspruch : Bool := false
  /-- Alle Gesellschafter stimmen zu (§ 1191 Abs 2). -/
  alleGesellschafterStimmenZu : Bool := false
  /-- Der Gesellschaftsvertrag verlangt gemeinsames Handeln der Geschäftsführer (§ 1190 Abs 2). -/
  gesamtgeschaeftsfuehrung : Bool := false
  /-- Alle geschäftsführenden Gesellschafter stimmen zu (§ 1190 Abs 2). -/
  alleGeschaeftsfuehrerStimmenZu : Bool := false
  /-- Gefahr im Verzug (§ 1190 Abs 2). -/
  gefahrImVerzug : Bool := false
  deriving DecidableEq, Repr

/-- Darf die Handlung vorgenommen werden? Außergewöhnliche Geschäfte brauchen einen einstimmigen Beschluss
    aller Gesellschafter (§ 1191 Abs 2). Gewöhnliche Geschäfte darf jeder Geschäftsführer allein
    vornehmen, solange kein anderer Geschäftsführer widerspricht (§ 1190 Abs 1); bei vereinbarter
    Gesamtgeschäftsführung braucht jedes Geschäft die Zustimmung aller Geschäftsführer, außer bei Gefahr
    im Verzug (§ 1190 Abs 2). -/
def zulaessig (b : Beschlusslage) : Bool :=
  if b.ausserordentlich then b.alleGesellschafterStimmenZu
  else if b.gesamtgeschaeftsfuehrung then b.alleGeschaeftsfuehrerStimmenZu || b.gefahrImVerzug
  else !b.widerspruch

/-- § 1197 Abs 2: Bei einer unternehmerisch tätigen Außengesellschaft (oder wenn sich die Gesellschafter
    als Unternehmer beteiligen) werden alle Gesellschafter aus dem Handeln eines Gesellschafters auch dann
    berechtigt und verpflichtet, wenn dieser nicht oder nur beschränkt vertretungsbefugt war, der Dritte
    den Mangel aber weder kannte noch kennen musste. Hat der Handelnde Vertretungsmacht, bindet er alle. -/
def bindetAlle (vertretungsbefugt unternehmerischOderUnternehmerBeteiligt dritterGutglaeubig : Bool) : Bool :=
  vertretungsbefugt || (unternehmerischOderUnternehmerBeteiligt && dritterGutglaeubig)

/-- Wie die Gesellschafter einem Dritten haften. -/
inductive Haftung where
  /-- Als Gesamtschuldner (§ 1199 Abs 1). -/
  | gesamtschuldner
  /-- Wie mit dem Dritten vereinbart (§ 1199 Abs 1: „wenn mit diesen nichts anderes vereinbart ist“). -/
  | wieVereinbart
  deriving DecidableEq, Repr

/-- § 1199 Abs 1: Für gesellschaftsbezogene Verbindlichkeiten gegenüber Dritten haften die Gesellschafter
    als Gesamtschuldner, wenn mit dem Dritten nichts anderes vereinbart ist. -/
def haftung (mitDritterAndersVereinbart : Bool) : Haftung :=
  if mitDritterAndersVereinbart then .wieVereinbart else .gesamtschuldner

/-- Wer aus einem Rechtsgeschäft verpflichtet wird. -/
inductive Verpflichtet where
  /-- Alle Gesellschafter. -/
  | alleGesellschafter
  /-- Nur der Handelnde (§ 1199 Abs 2). -/
  | nurHandelnder
  deriving DecidableEq, Repr

/-- § 1199 Abs 2: Schließt ein Gesellschafter auf Rechnung der Gesellschaft, aber im eigenen Namen ab,
    wird er allein dem Dritten gegenüber berechtigt und verpflichtet. Handelt er im Namen der Gesellschaft,
    werden alle Gesellschafter nur verpflichtet, wenn er Vertretungsmacht hat oder § 1197 Abs 2 eingreift
    (`bindetAlle`); sonst weiß das Modell nicht, wer verpflichtet wird (`none`: etwa Haftung des
    Handelnden ohne Vertretungsmacht, nicht modelliert). -/
def verpflichtet (imEigenenNamen vertretungsbefugt unternehmerischOderUnternehmerBeteiligt
    dritterGutglaeubig : Bool) : Option Verpflichtet :=
  if imEigenenNamen then some .nurHandelnder
  else if bindetAlle vertretungsbefugt unternehmerischOderUnternehmerBeteiligt dritterGutglaeubig then
    some .alleGesellschafter
  else none

/-- § 1202 Abs 1: Der eintretende Gesellschafter haftet für Verbindlichkeiten aus der Zeit vor seinem Eintritt
    nur, soweit er den Rechtsverhältnissen beitritt, auf denen sie beruhen. -/
def eintretenderHaftet (beigetreten : Bool) : Bool := beigetreten

/-- § 1202 Abs 2: Der ausscheidende Gesellschafter haftet für vor dem Ausscheiden begründete Verbindlichkeiten
    weiter. Stimmt der Dritte einer Entlassung aus der Haftung nicht zu, haftet er nur für Schulden, die
    „innerhalb von fünf Jahren nach seinem Ausscheiden fällig werden“: bis zum Tag, der dem Tag des Ausscheidens
    nach Benennung entspricht (§ 902 Abs 2 ABGB; die Fälligkeit ist keine Handlung, ein freier Tag verschiebt
    nichts). Eingaben sind der Tag des Ausscheidens und der Tag der Fälligkeit. -/
def ausscheidenderHaftet (dritterStimmtEntlassungZu : Bool) (ausscheiden faellig : Datum) : Bool :=
  !dritterStimmtEntlassungZu && Datum.le faellig (ausscheiden.plusJahre 5)

/-- Eine Gesellschaft kann nur eine Gesellschaft bürgerlichen Rechts sein, wenn der Tatbestand erfüllt ist
    und keine andere Form gewählt wurde. -/
theorem gesbr_iff (s : Sachverhalt) :
    einstufung s = .gesbr ↔
      (2 ≤ s.personen ∧ s.vertrag = true ∧ s.gemeinsamerZweck = true ∧ s.bestimmteTaetigkeit = true ∧
        s.andereFormGewaehlt = false) := by
  unfold einstufung
  by_cases h2 : 2 ≤ s.personen <;>
    cases hv : s.vertrag <;> cases hz : s.gemeinsamerZweck <;> cases ht : s.bestimmteTaetigkeit <;>
    cases ha : s.andereFormGewaehlt <;> simp [h2]

/-- Ohne Vertrag (auch ohne stillschweigenden, mit Absicht geschlossenen) entsteht keine Gesellschaft, auch
    wenn mehrere Personen gemeinsam tätig sind. -/
theorem ohne_vertrag_keine_gesbr (s : Sachverhalt) (h : s.vertrag = false) :
    einstufung s = .keineGesellschaft := by
  simp [einstufung, h]

/-- Eine Person allein bildet nie eine Gesellschaft. -/
theorem eine_person_keine_gesellschaft (s : Sachverhalt) (h : s.personen ≤ 1) :
    einstufung s = .keineGesellschaft := by
  have : ¬ 2 ≤ s.personen := by omega
  simp [einstufung, this]

/-- § 1175 Abs 2: Eine Gesellschaft bürgerlichen Rechts ist nie rechtsfähig. -/
theorem gesbr_nie_rechtsfaehig (s : Sachverhalt) (h : einstufung s = .gesbr) :
    rechtsfaehig (einstufung s) = some false := by
  simp [h, rechtsfaehig]

/-- § 1191 Abs 2: Ein außergewöhnliches Geschäft ist nur zulässig, wenn alle Gesellschafter zustimmen,
    unabhängig von Widerspruch, Gesamtgeschäftsführung und Gefahr im Verzug. -/
theorem ausserordentlich_braucht_einstimmigkeit (b : Beschlusslage) (h : b.ausserordentlich = true)
    (hz : zulaessig b = true) : b.alleGesellschafterStimmenZu = true := by
  simpa [zulaessig, h] using hz

/-- § 1190 Abs 1: Ein gewöhnliches Geschäft ohne vereinbarte Gesamtgeschäftsführung muss unterbleiben,
    wenn ein anderer Geschäftsführer widerspricht. -/
theorem widerspruch_stoppt_gewoehnliches (b : Beschlusslage) (h1 : b.ausserordentlich = false)
    (h2 : b.gesamtgeschaeftsfuehrung = false) (h3 : b.widerspruch = true) : zulaessig b = false := by
  simp [zulaessig, h1, h2, h3]

/-- § 1202 Abs 2: Wird die Schuld später als fünf Jahre nach dem Ausscheiden fällig, haftet der Ausscheidende
    nicht mehr. -/
theorem nachhaftung_endet (z : Bool) (a f : Datum) (h : Datum.lt (a.plusJahre 5) f = true) :
    ausscheidenderHaftet z a f = false := by
  simp [ausscheidenderHaftet, Datum.le_eq_false_of_lt _ _ h]

/-- § 1202 Abs 2, Grenztage: Ausscheiden am 10. März 2027; eine am 10. März 2032 fällige Schuld haftet noch, eine am
    11. März 2032 fällige nicht. Mit Zustimmung zur Entlassung haftet der Ausscheidende nie. -/
theorem nachhaftung_grenztage :
    ausscheidenderHaftet false ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ = true ∧
    ausscheidenderHaftet false ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ = false ∧
    ausscheidenderHaftet true ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ = false := by
  decide

/-- Zwei Freunde bauen gemeinsam Websites, ohne je etwas vereinbart zu haben: keine Gesellschaft. Haben
    sie (auch stillschweigend, mit entsprechender Absicht) einen Vertrag geschlossen, bilden sie eine
    Gesellschaft bürgerlichen Rechts, die nicht rechtsfähig ist. Haben sie eine andere Form gewählt, ist es
    keine Gesellschaft bürgerlichen Rechts; eine einzelne Person bildet nie eine Gesellschaft. -/
theorem zwei_freunde_websites :
    einstufung { personen := 2, gemeinsamerZweck := true, bestimmteTaetigkeit := true } =
      .keineGesellschaft ∧
    einstufung { personen := 2, vertrag := true, gemeinsamerZweck := true, bestimmteTaetigkeit := true } =
      .gesbr ∧
    einstufung { personen := 2, vertrag := true, gemeinsamerZweck := true, bestimmteTaetigkeit := true,
                 andereFormGewaehlt := true } = .andereGesellschaft ∧
    einstufung { personen := 1, vertrag := true, gemeinsamerZweck := true, bestimmteTaetigkeit := true } =
      .keineGesellschaft ∧
    rechtsfaehig .gesbr = some false ∧ rechtsfaehig .keineGesellschaft = none := by
  decide

/-- Die Vermutung der Außengesellschaft und ihre Grenze gegenüber Dritten (§ 1176): Wer ein Unternehmen
    betreibt, ist vermutlich Außengesellschaft; ein vertraglicher Ausschluss wirkt gegen einen Dritten nur,
    wenn dieser Bescheid wusste, oder außerhalb des Vermutungsfalls immer. -/
theorem aussengesellschaft :
    aussenVermutet true false = true ∧ aussenVermutet false true = true ∧
    aussenVermutet false false = false ∧
    innenEntgegenhaltbar true true false = false ∧ innenEntgegenhaltbar true true true = true ∧
    innenEntgegenhaltbar true false false = true ∧ innenEntgegenhaltbar false true true = false := by
  decide

/-- Geschäftsführung (§§ 1190, 1191): Ein gewöhnliches Geschäft ohne Widerspruch ist zulässig, mit
    Widerspruch nicht; ein außergewöhnliches Geschäft nur bei Zustimmung aller; bei Gesamtgeschäftsführung
    braucht es alle Geschäftsführer oder Gefahr im Verzug (dann sogar ohne Zustimmung). -/
theorem geschaeftsfuehrung_beispiele :
    zulaessig {} = true ∧ zulaessig { widerspruch := true } = false ∧
    zulaessig { ausserordentlich := true } = false ∧
    zulaessig { ausserordentlich := true, alleGesellschafterStimmenZu := true } = true ∧
    zulaessig { ausserordentlich := true, gefahrImVerzug := true } = false ∧
    zulaessig { gesamtgeschaeftsfuehrung := true } = false ∧
    zulaessig { gesamtgeschaeftsfuehrung := true, gefahrImVerzug := true } = true ∧
    zulaessig { gesamtgeschaeftsfuehrung := true, alleGeschaeftsfuehrerStimmenZu := true } = true := by
  decide

/-- Haftung und Vertretung nach außen (§§ 1197, 1199, 1202). -/
theorem haftung_beispiele :
    bindetAlle false true true = true ∧ bindetAlle false true false = false ∧
    bindetAlle false false true = false ∧ bindetAlle true false false = true ∧
    haftung false = .gesamtschuldner ∧ haftung true = .wieVereinbart ∧
    verpflichtet true false false false = some .nurHandelnder ∧
    verpflichtet false true false false = some .alleGesellschafter ∧
    verpflichtet false false true true = some .alleGesellschafter ∧
    verpflichtet false false false false = none ∧
    eintretenderHaftet false = false ∧ eintretenderHaftet true = true ∧
    ausscheidenderHaftet false ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ = true ∧
    ausscheidenderHaftet false ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ = false ∧
    ausscheidenderHaftet true ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ = false := by
  decide

end AustrianLawLean.ABGB.Gesellschaft
