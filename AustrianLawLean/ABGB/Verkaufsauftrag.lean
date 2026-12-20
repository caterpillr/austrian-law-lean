import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verkaufsauftrag und gerichtliche Verkäufe (§§ 1086 bis 1089 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Vierundzwanzigsten Hauptstück „Von dem Kaufvertrage“: § 1086 (`NOR12018815`, Überschrift „Verkaufsauftrag.“), § 1087 (`NOR12018816`), § 1088 (`NOR12018817`), § 1089 (`NOR12018818`). Zum Eigentumserwerb vom Nichtberechtigten (§ 367) siehe `ABGB.Eigentum`, zum Bevollmächtigungsvertrag `ABGB.Bevollmaechtigung`.

Zitate:
* **§ 1086 ABGB:** „Wenn jemand seine bewegliche Sache einem Andern für einen gewissen Preis zum Verkaufe übergibt, mit der Bedingung, daß ihm der Uebernehmer binnen einer festgesetzten Zeit entweder das bestimmte Kaufgeld liefern oder die Sache zurückstellen soll; so ist der Uebergeber vor Verlauf der Zeit die Sache zurück zu fordern nicht berechtiget; der Uebernehmer aber muß nach deren Ablauf das bestimmte Kaufgeld entrichten.“
* **§ 1087 ABGB:** „Während der festgesetzten Zeit bleibt der Uebergeber Eigenthümer, der Uebernehmer haftet ihm für den durch sein Verschulden verursachten Schaden, und es werden ihm bey Zurückstellung der Sache nur solche Kosten vergütet, die dem Uebergeber zum Nutzen gereichen.“
* **§ 1088 ABGB:** „Ist die Sache unbeweglich; oder ist der Preis, oder die Zahlungsfrist nicht bestimmt; so wird der Uebernehmer wie ein Gewalthaber angesehen. In keinem Falle kann die zum Verkaufe anvertraute Sache dem Dritten, welcher sie von dem Uebernehmer redlicher Weise an sich gebracht hat, abgefordert werden (§. 367).“
* **§ 1089 ABGB:** „Auch bey gerichtlichen Verkäufen finden die über Verträge, und den Tausch- und Kaufvertrag insbesondere aufgestellten Vorschriften in der Regel Statt; in so fern nicht in diesem Gesetze, oder in der Gerichtsordnung eigene Anordnungen enthalten sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Trefferzahlen: § 1086: 12 (die ersten zehn gelesen), § 1087: 1 (gelesen), § 1088: 9 (alle gelesen), § 1089: 4 (alle gelesen). Nicht abgefragt: die zwei übrigen Treffer zu § 1086, VwGH und VfGH.
* **§ 1086, OGH RS0020248** (`ECLI:AT:OGH0002:1993:RS0020248`, 2 Entscheidungen, zuletzt 2006): Nach der Wahl durch Abschluss des Kaufvertrages mit einem Dritten gehe »das wirtschaftliche Risiko auf den Übernehmer über. Da er stets auf eigene Rechnung und im eigenen Namen handelt, hat er einen allfällig erzielten Mehrerlös nicht herauszugeben, wenn er die Sache zu einem höheren als den festgesetzten Preis verkauft, ist aber andererseits verpflichtet, den festgesetzten Kaufpreis zu entrichten, wenn er billiger verkauft.« **RS0019493** (`ECLI:AT:OGH0002:1987:RS0019493`, 1 Entscheidung, 1987, auch bei § 1088): Handle der Übernehmer nicht im eigenen, sondern im fremden Namen, liege kein echter Verkaufsauftrag vor, sondern nach § 1088 ein Bevollmächtigungsvertrag. **RS0020256** (`ECLI:AT:OGH0002:1975:RS0020256`, 2 Entscheidungen, zuletzt 1984): Beim unregelmäßigen Verkaufsauftrag (Trödelkommission: keine Frist, Eigentumsvorbehalt bis zur Ablieferung des festgesetzten Kaufgeldes) sei nicht nur die Ware, sondern auch deren Erlös anvertraut. **RS0020259** (`ECLI:AT:OGH0002:1974:RS0020259`, 1 Entscheidung, 1974): Der Verkauf unter einem vereinbarten Mindestpreis sei an sich noch keine Zueignungshandlung. **RS0024935** (`ECLI:AT:OGH0002:1961:RS0024935`, 1 Entscheidung, 1961, auch bei § 1087): »Solange die mittels Trödelvertrag übernommene Sache ein Eigentumsobjekt des Übergebers bleibt, ist sie dem Übernehmer anvertraut.« **RS0026220**, **RS0020680**, **RS0024933**, **RS0012007**: Abgrenzung zu ähnlichen Vereinbarungen und zum Bevollmächtigungsvertrag, Selbsteintritt; nicht modelliert.
* **§ 1088, OGH RS0020262** (`ECLI:AT:OGH0002:1993:RS0020262`, 5 Entscheidungen, zuletzt 2020): »Die Anordnung des § 1088 Satz 1 ABGB, dass Verträge, denen ein Merkmal des echten Verkaufsauftrages fehlt, als Bevollmächtigungsvertrag anzusehen seien, ist nur eine Auslegungsregel, der nur dann zu folgen ist, wenn der Parteiwille nichts anderes ergibt und die dann nicht passt, wenn der Übernehmer auf eigene Rechnung handeln soll. In diesem Fall ist ein dem Verkaufsauftrag ähnlicher Vertrag eigener Art anzunehmen.« **RS0109271** (`ECLI:AT:OGH0002:1998:RS0109271`, 2 Entscheidungen, zuletzt 1998): Während für § 367 Vertrauen auf das Eigentum des Veräußerers erforderlich sei, betreffe § 1088 zweiter Satz den Fall, in dem »wirklich eine Sache zum Verkauf anvertraut und damit eine Veräußerungsbefugnis begründet wird«; dem hinsichtlich der Verfügungsmacht und ihres Umfangs gutgläubigen Käufer schade die Beschränkung dann nicht. **RS0109270** (`ECLI:AT:OGH0002:1998:RS0109270`, 1 Entscheidung, 1998): § 1088 wolle dem gutgläubigen Käufer das Risiko der richtigen Beurteilung des Umfangs der Veräußerungsbefugnis des Trödlers abnehmen. **RS0025103** (`ECLI:AT:OGH0002:1968:RS0025103`, 2 Entscheidungen, zuletzt 1968): Auf den unregelmäßigen Verkaufsauftrag seien die Grundsätze des Bevollmächtigungsvertrages anzuwenden, auch die Rechnungslegungspflicht nach § 1002.
* **§ 1089, OGH RS0003681** (`ECLI:AT:OGH0002:1974:RS0003681`, 1 Entscheidung, 1974): Nach dem Wortlaut des § 1089 erster Halbsatz finden die Vorschriften über Verträge und den Kaufvertrag auch bei gerichtlichen Verkäufen in der Regel statt; auf den gerichtlichen Zwangsverkauf lasse sich das aber nicht beziehen, weil dieser die Wirkung eines Kaufvertrages zwischen dem Verpflichteten und dem Ersteher nicht hervorbringe; nach herrschender Lehre sei die Zwangsversteigerung »kein Kaufvertrag, sondern ein Akt öffentlichen Rechts«. **RS0002739** (`ECLI:AT:OGH0002:1987:RS0002739`, 9 Entscheidungen, zuletzt 2020): Für den Umfang des Eigentumserwerbs durch Zuschlag sei in erster Linie der Inhalt der Versteigerungsbedingungen und des Versteigerungsediktes maßgebend. **RS0003033**, **RS0003678**: Pflichten des Erstehers, Typenschein; nicht modelliert.

## Spannungen

### § 1088: Die Einordnung des Übernehmers als Gewalthaber gilt nur als Auslegungsregel
**Art:** Einschränkung

**Wortlaut:** § 1088 „Ist die Sache unbeweglich; oder ist der Preis, oder die Zahlungsfrist nicht bestimmt; so wird der Uebernehmer wie ein Gewalthaber angesehen.“ (`NOR12018817`)

**Rechtsprechung:** OGH RS0020262: Die Anordnung sei »nur eine Auslegungsregel, der nur dann zu folgen ist, wenn der Parteiwille nichts anderes ergibt und die dann nicht passt, wenn der Übernehmer auf eigene Rechnung handeln soll«; dann sei ein dem Verkaufsauftrag ähnlicher Vertrag eigener Art anzunehmen. OGH RS0019493: Wer im fremden Namen handelt, hat keinen echten Verkaufsauftrag, sondern einen Bevollmächtigungsvertrag.

**Modell:** Zwei Lesarten (`LesartEinordnung`): nach dem Wortlaut gilt der Übernehmer als Gewalthaber, sobald eine der drei Voraussetzungen fehlt; nach der Rechtsprechung gilt das nur, wenn der Übernehmer nicht auf eigene Rechnung handelt (sonst Vertrag eigener Art), und wer im fremden Namen handelt, ist ohnehin Gewalthaber (`einordnung1088`, `lesarten_einordnung_weichen_ab`). Der Wortlaut des § 1086 nennt das Handeln im eigenen Namen nicht.

### § 1089: gerichtliche Verkäufe und Zwangsversteigerung
**Art:** Einschränkung

**Wortlaut:** § 1089 „Auch bey gerichtlichen Verkäufen finden die über Verträge, und den Tausch- und Kaufvertrag insbesondere aufgestellten Vorschriften in der Regel Statt; in so fern nicht in diesem Gesetze, oder in der Gerichtsordnung eigene Anordnungen enthalten sind.“ (`NOR12018818`)

**Rechtsprechung:** OGH RS0003681: Auf den gerichtlichen Zwangsverkauf lasse sich der Satz nicht beziehen, weil dieser die Wirkung eines Kaufvertrages nicht hervorbringe; die Zwangsversteigerung sei nach herrschender Lehre »kein Kaufvertrag, sondern ein Akt öffentlichen Rechts«.

**Modell:** Zwei Lesarten (`LesartGerichtlicherVerkauf`, `kaufvorschriften1089`): Nach dem Wortlaut gelten die Kaufvorschriften „in der Regel“ bei allen gerichtlichen Verkäufen; nach RS0003681 nicht bei der Zwangsversteigerung. Sie weichen nur bei der Zwangsversteigerung ab (`lesarten_gerichtlicher_verkauf_weichen_nur_ab`). Was „gerichtliche Verkäufe“ außer der Zwangsversteigerung sind (etwa die Feilbietung bei der Teilung), sagt der Wortlaut nicht; das Modell nimmt die Art des Verkaufs als Eingabe.

**Wortlautfragen** (nicht als Spannung geführt, weil Wortlaut und Rechtsprechung nicht belegt auseinandergehen):
* § 1086 nennt eine „festgesetzte Zeit“, binnen der der Übernehmer das Kaufgeld liefern oder die Sache zurückstellen soll, und lässt ihn „nach deren Ablauf“ das Kaufgeld entrichten. Ob ein Übernehmer, der die Sache erst nach Fristablauf zurückstellt, vom Kaufgeld frei wird, sagt der Wortlaut nicht; das Modell lässt nur eine Rückstellung oder Lieferung binnen der Zeit gelten (Annahme 3).
* § 1086 sagt, der Übergeber sei „vor Verlauf der Zeit“ nicht berechtigt, die Sache zurückzufordern. Ob er es nach Ablauf ist, sagt der Wortlaut nicht (er verpflichtet den Übernehmer dann zum Kaufgeld); das Modell sperrt die Rückforderung nur bis zum letzten Tag der Frist und trifft nach Ablauf keine Aussage (`rueckforderungGesperrt1086`).
* § 1087 vergütet bei Zurückstellung „nur solche Kosten“, die dem Übergeber zum Nutzen gereichen. Ob eine Aufwendung nützlich war, ist eine Wertung; das Modell gibt eine Unter- und Obergrenze des Ersatzes an (`ersatzUntergrenze1087`, `ersatzObergrenze1087`) und entscheidet offene Wertungen nicht.
* § 1088 Satz 2 sagt „in keinem Falle“. Ob der Dritte redlich erworben hat, ist eine Wertung (`ausgeschlossen1088`); fehlt die Redlichkeit, sagt Satz 2 nichts über die Abforderung (Annahme 5). Zum Eigentumserwerb vom Nichtberechtigten nach § 367 siehe `ABGB.Eigentum`.

## Befunde

* **§ 1086: Binnen der festgesetzten Zeit muss der Übernehmer das Kaufgeld liefern oder die Sache zurückstellen; bis zum Ende der Zeit darf der Übergeber die Sache nicht zurückfordern; danach schuldet der Übernehmer das bestimmte Kaufgeld (`rueckforderung_gesperrt_bis_ende`, `lage1086_am_letzten_tag`, `kaufgeld_nach_ablauf`, `lage1086_beispiele`).**
* **§ 1086 und RS0020248: Der Übernehmer behält den Mehrerlös und trägt den Mindererlös gegenüber dem bestimmten Kaufgeld (`ergebnis_mehrerloes`, `ergebnis_mindererloes`, `ergebnis_gleich`).**
* **§ 1087: Ersetzt werden nur nützliche Kosten; der Ersatz liegt zwischen einer Unter- und einer Obergrenze, die bei entschiedenen Wertungen zusammenfallen (`untergrenze_le_obergrenze`, `grenzen_fallen_zusammen`, `ersatz1087_beispiel`).**
* **§ 1088 Satz 1: Fehlt eine der Voraussetzungen des Verkaufsauftrags (unbewegliche Sache, Preis oder Zahlungsfrist nicht bestimmt), gilt der Übernehmer nach dem Wortlaut als Gewalthaber (`wortlaut_gewalthaber_bei_fehlendem_merkmal`, `wortlaut_verkaufsauftrag_bei_allen_merkmalen`).**
* **§ 1088 Satz 2: Der redliche Dritte kann die Sache nicht herausgeben müssen (`redlicher_dritter_geschuetzt`, `unredlicher_dritter_nicht_erfasst`).**
* **Spannungen:** `lesarten_einordnung_weichen_ab`, `lesarten_gerichtlicher_verkauf_weichen_nur_ab`.

**Annahmen:** (1) Beträge sind ganze Cent; Erlös und Kaufgeld sind Eingaben. (2) Ob die Sache beweglich, der Preis und die Zahlungsfrist bestimmt sind, ob der Übernehmer im eigenen Namen und auf eigene Rechnung handelt und ob der Dritte redlich erwarb, sind Tatsachen oder Wertungen und Eingaben. (3) Der letzte Tag der festgesetzten Zeit gehört noch zur Zeit („binnen“, „vor Verlauf“, „nach deren Ablauf“). Die Zeit ist ein gültiger Kalendertag; Lieferung des Kaufgeldes und Rückstellung zählen nur, wenn sie spätestens am letzten Tag erfolgen. (4) Die Wertung „nützlich“ (§ 1087) ist `ja`, `nein` oder `offen`; offen bleibt offen. (5) `ausgeschlossen1088` mit `nein` heißt nur: Satz 2 schließt die Abforderung nicht aus.

## Nicht modelliert

* § 1086: Die Abgrenzung zu ähnlichen Vereinbarungen (RS0026220, RS0020680, RS0024933), strafrechtliche Fragen der Zueignung (RS0020259), die Rückgabe des Erlöses beim unregelmäßigen Verkaufsauftrag (RS0020256).
* § 1087: Die Haftung für Verschulden (Schadenersatz allgemein, siehe `ABGB.Schadenersatz`), der Eigentumserwerb und die Verfügungsbefugnis des Übernehmers (RS0024935).
* § 1088: Der Selbsteintritt (RS0012007), der Umfang der Veräußerungsbefugnis (RS0109271, RS0109270), die Anwendung der Regeln des Bevollmächtigungsvertrags (RS0025103; siehe `ABGB.Bevollmaechtigung`, `ABGB.GewalthaberPflichten`).
* § 1089: Das Zwangsversteigerungsverfahren, der Umfang des Eigentumserwerbs durch Zuschlag (RS0002739), die Pflichten des Erstehers (RS0003033) und die Ausfolgung des Typenscheins (RS0003678).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1086 bis 1089 ABGB, OGH RS0020248, RS0020262, RS0003681 | `rueckforderung_gesperrt_bis_ende`, `lage1086_am_letzten_tag`, `kaufgeld_nach_ablauf`, `ergebnis_mehrerloes`, `ergebnis_mindererloes`

namespace AustrianLawLean.ABGB.Verkaufsauftrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Frist des Verkaufsauftrags (§ 1086) -/

/-- Lage des Übernehmers nach § 1086. -/
inductive Lage where
  /-- Die festgesetzte Zeit läuft noch. -/
  | frist
  /-- Der Übernehmer hat binnen der Zeit das Kaufgeld geliefert oder die Sache zurückgestellt. -/
  | erfuellt
  /-- Die Zeit ist abgelaufen: Der Übernehmer muss das bestimmte Kaufgeld entrichten (Cent). -/
  | kaufgeldSchuldig (cent : Nat)
  deriving DecidableEq, Repr

/-- § 1086: Der Übernehmer soll binnen der festgesetzten Zeit (letzter Tag `ende`) entweder das bestimmte Kaufgeld liefern oder die Sache zurückstellen; liefert oder stellt er bis zum letzten Tag, ist erfüllt; läuft die Zeit noch, ist sie offen; nach Ablauf muss er das bestimmte Kaufgeld entrichten. `kaufgeldAm` und `zurueckAm`: Tage der Lieferung des Kaufgeldes und der Rückstellung, falls geschehen (Annahme 3). -/
def lage1086 (ende stichtag : Datum) (preis : Nat) (kaufgeldAm zurueckAm : Option Datum) : Lage :=
  let rechtzeitig (a : Option Datum) : Bool :=
    match a with
    | some d => Datum.le d ende
    | none => false
  if rechtzeitig kaufgeldAm || rechtzeitig zurueckAm then .erfuellt
  else if Datum.le stichtag ende then .frist
  else .kaufgeldSchuldig preis

/-- § 1086: Ist der Übergeber vor Verlauf der Zeit nicht berechtigt, die Sache zurückzufordern? `true`: Die Rückforderung ist bis zum letzten Tag der Zeit durch § 1086 gesperrt; `false`: § 1086 sperrt sie nicht (der Wortlaut sagt über die Zeit nach dem Ablauf nichts, siehe Wortlautfragen). -/
def rueckforderungGesperrt1086 (ende stichtag : Datum) : Bool := Datum.le stichtag ende

/-- **Befund (§ 1086):** Bis zum letzten Tag der Zeit ist die Rückforderung gesperrt, am Tag danach nicht mehr durch § 1086. -/
theorem rueckforderung_gesperrt_bis_ende (e : Datum) :
    rueckforderungGesperrt1086 e e = true := by
  simp [rueckforderungGesperrt1086, Datum.le]

/-- **Befund (§ 1086):** Wird am letzten Tag der Zeit das Kaufgeld geliefert, ist erfüllt. -/
theorem lage1086_am_letzten_tag (e s : Datum) (p : Nat) (z : Option Datum) :
    lage1086 e s p (some e) z = .erfuellt := by
  simp [lage1086, Datum.le]

/-- **Befund (§ 1086):** Ist die Zeit abgelaufen und weder das Kaufgeld geliefert noch die Sache zurückgestellt, muss der Übernehmer das bestimmte Kaufgeld entrichten. -/
theorem kaufgeld_nach_ablauf (e s : Datum) (p : Nat) (h : Datum.lt e s = true) :
    lage1086 e s p none none = .kaufgeldSchuldig p := by
  have h' : Datum.le s e = false := Datum.le_eq_false_of_lt s _ h
  simp [lage1086, h']

/-- Beispiele (Grenzen): Frist bis 31. 3. 2027, Kaufgeld 50 000 Cent. Rückstellung am 31. 3. erfüllt, am 1. 4. nicht mehr (Kaufgeld geschuldet); ohne Handlung am 31. 3. noch Frist, am 1. 4. Kaufgeld; Kaufgeld am 1. 4. zählt nicht; Rückforderung bis 31. 3. gesperrt, am 1. 4. nicht. -/
theorem lage1086_beispiele :
    lage1086 ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ 50000 none (some ⟨2027, 3, 31⟩) = .erfuellt ∧
    lage1086 ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ 50000 none (some ⟨2027, 4, 1⟩) = .kaufgeldSchuldig 50000 ∧
    lage1086 ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ 50000 none none = .frist ∧
    lage1086 ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ 50000 none none = .kaufgeldSchuldig 50000 ∧
    lage1086 ⟨2027, 3, 31⟩ ⟨2027, 4, 5⟩ 50000 (some ⟨2027, 4, 1⟩) none = .kaufgeldSchuldig 50000 ∧
    rueckforderungGesperrt1086 ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = true ∧ rueckforderungGesperrt1086 ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = false := by
  decide +kernel

/-- RS0020248 zu § 1086: Hat der Übernehmer die Sache auf eigene Rechnung verkauft, behält er den Mehrerlös und trägt den Mindererlös gegenüber dem bestimmten Kaufgeld; sein Ergebnis ist Erlös minus Kaufgeld (Cent). -/
def ergebnisUebernehmer (erloes kaufgeld : Int) : Int := erloes - kaufgeld

/-- **Befund (RS0020248, Rechtsprechungssatz):** Bei Mehrerlös bleibt der Überschuss beim Übernehmer (Ergebnis positiv). -/
theorem ergebnis_mehrerloes (e k : Int) (h : k < e) : 0 < ergebnisUebernehmer e k := by
  simp only [ergebnisUebernehmer]; omega

/-- **Befund (RS0020248, Rechtsprechungssatz):** Bei Mindererlös trägt der Übernehmer den Fehlbetrag (Ergebnis negativ). -/
theorem ergebnis_mindererloes (e k : Int) (h : e < k) : ergebnisUebernehmer e k < 0 := by
  simp only [ergebnisUebernehmer]; omega

/-- **Befund (RS0020248, Rechtsprechungssatz):** Bei gleichem Erlös ist das Ergebnis null. -/
theorem ergebnis_gleich (k : Int) : ergebnisUebernehmer k k = 0 := by
  simp [ergebnisUebernehmer]

/-! ## Kostenersatz bei Zurückstellung (§ 1087) -/

/-- Eine Aufwendung des Übernehmers: Betrag in Cent und die Wertung, ob sie dem Übergeber zum Nutzen gereicht. -/
structure Aufwand where
  /-- Betrag in Cent. -/
  betrag : Nat
  /-- Gereicht die Aufwendung dem Übergeber zum Nutzen? -/
  nuetzlich : Wertung
  deriving DecidableEq, Repr

/-- § 1087: Untergrenze des Ersatzes: nur die feststehend nützlichen Kosten. -/
def ersatzUntergrenze1087 : List Aufwand → Nat
  | [] => 0
  | a :: r => (if a.nuetzlich = .ja then a.betrag else 0) + ersatzUntergrenze1087 r

/-- § 1087: Obergrenze des Ersatzes: alle nicht feststehend unnützen Kosten (nützlich oder offen). -/
def ersatzObergrenze1087 : List Aufwand → Nat
  | [] => 0
  | a :: r => (if a.nuetzlich = .nein then 0 else a.betrag) + ersatzObergrenze1087 r

/-- **Befund (§ 1087):** Die Untergrenze des Ersatzes liegt nie über der Obergrenze. -/
theorem untergrenze_le_obergrenze (l : List Aufwand) : ersatzUntergrenze1087 l ≤ ersatzObergrenze1087 l := by
  induction l with
  | nil => simp [ersatzUntergrenze1087, ersatzObergrenze1087]
  | cons a r ih =>
    simp only [ersatzUntergrenze1087, ersatzObergrenze1087]
    cases a.nuetzlich <;> simp <;> omega

/-- **Befund (§ 1087):** Ist keine Wertung offen, fallen Unter- und Obergrenze zusammen; der Ersatz steht dann fest. -/
theorem grenzen_fallen_zusammen (l : List Aufwand) (h : ∀ a ∈ l, a.nuetzlich ≠ .offen) :
    ersatzUntergrenze1087 l = ersatzObergrenze1087 l := by
  induction l with
  | nil => rfl
  | cons a r ih =>
    have ha := h a (List.mem_cons_self ..)
    have hr := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    simp only [ersatzUntergrenze1087, ersatzObergrenze1087, hr]
    cases h' : a.nuetzlich <;> simp_all

/-- Beispiel (Nicht-Leerheit, Grenzen): Drei Aufwendungen zu 1 000 (nützlich), 400 (nicht nützlich) und 250 Cent (offen): Der Ersatz liegt zwischen 1 000 und 1 250 Cent. -/
theorem ersatz1087_beispiel :
    ersatzUntergrenze1087 [⟨1000, .ja⟩, ⟨400, .nein⟩, ⟨250, .offen⟩] = 1000 ∧
    ersatzObergrenze1087 [⟨1000, .ja⟩, ⟨400, .nein⟩, ⟨250, .offen⟩] = 1250 := by
  decide

/-! ## Einordnung als Verkaufsauftrag oder Gewaltgeber (§ 1088 Satz 1) -/

/-- Lesart zu § 1088 Satz 1: Wortlaut oder Rechtsprechung (RS0020262, RS0019493). -/
inductive LesartEinordnung where
  /-- „so wird der Uebernehmer wie ein Gewalthaber angesehen“, sobald eine Voraussetzung fehlt. -/
  | wortlaut
  /-- Nur Auslegungsregel; im fremden Namen: Bevollmächtigungsvertrag; bei Handeln auf eigene Rechnung Vertrag eigener Art. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Einordnung des Vertrags. -/
inductive Einordnung where
  /-- Echter Verkaufsauftrag nach § 1086. -/
  | verkaufsauftrag
  /-- Der Übernehmer wird wie ein Gewalthaber angesehen (§ 1002 ff). -/
  | gewalthaber
  /-- Dem Verkaufsauftrag ähnlicher Vertrag eigener Art (RS0020262). -/
  | vertragEigenerArt
  deriving DecidableEq, Repr

/-- § 1088 Satz 1: Ist die Sache unbeweglich oder sind Preis oder Zahlungsfrist nicht bestimmt, wird der Übernehmer wie ein Gewalthaber angesehen. Nach der Rechtsprechung (Lesart) ist das nur eine Auslegungsregel und auf den im fremden Namen Handelnden ohnehin anzuwenden. -/
def einordnung1088 (l : LesartEinordnung) (unbeweglich preisBestimmt zahlungsfristBestimmt imEigenenNamen eigeneRechnung : Bool) : Einordnung :=
  let merkmalFehlt := unbeweglich || !preisBestimmt || !zahlungsfristBestimmt
  match l with
  | .wortlaut => if merkmalFehlt then .gewalthaber else .verkaufsauftrag
  | .rechtsprechung =>
    if !imEigenenNamen then .gewalthaber
    else if merkmalFehlt then (if eigeneRechnung then .vertragEigenerArt else .gewalthaber)
    else .verkaufsauftrag

/-- **Befund (§ 1088 Satz 1):** Fehlt dem Vertrag eine Voraussetzung (unbewegliche Sache, unbestimmter Preis, unbestimmte Zahlungsfrist), gilt der Übernehmer nach dem Wortlaut als Gewalthaber. -/
theorem wortlaut_gewalthaber_bei_fehlendem_merkmal (n e : Bool) :
    einordnung1088 .wortlaut true true true n e = .gewalthaber ∧ einordnung1088 .wortlaut false false true n e = .gewalthaber ∧
    einordnung1088 .wortlaut false true false n e = .gewalthaber := by
  cases n <;> cases e <;> decide

/-- **Befund (§ 1088 Satz 1, § 1086):** Sind alle Voraussetzungen erfüllt, liegt nach dem Wortlaut ein Verkaufsauftrag vor. -/
theorem wortlaut_verkaufsauftrag_bei_allen_merkmalen (n e : Bool) :
    einordnung1088 .wortlaut false true true n e = .verkaufsauftrag := by
  cases n <;> cases e <;> decide

/-- **Befund (Spannung zu § 1088):** Die Lesarten weichen genau dann ab, wenn der Übernehmer im fremden Namen handelt und alle Voraussetzungen erfüllt sind, oder wenn er im eigenen Namen auf eigene Rechnung handelt und eine Voraussetzung fehlt. -/
theorem lesarten_einordnung_weichen_ab (u p z n e : Bool) :
    einordnung1088 .wortlaut u p z n e ≠ einordnung1088 .rechtsprechung u p z n e ↔
      (n = false ∧ u = false ∧ p = true ∧ z = true) ∨ (n = true ∧ e = true ∧ (u = true ∨ p = false ∨ z = false)) := by
  cases u <;> cases p <;> cases z <;> cases n <;> cases e <;> decide

/-- Beispiel (Nicht-Leerheit): Bewegliche Sache, bestimmter Preis, bestimmte Frist, eigener Name: Verkaufsauftrag in beiden Lesarten; ohne bestimmte Frist, aber auf eigene Rechnung: Gewalthaber nach dem Wortlaut, Vertrag eigener Art nach der Rechtsprechung. -/
theorem einordnung_beispiele :
    einordnung1088 .wortlaut false true true true false = .verkaufsauftrag ∧ einordnung1088 .rechtsprechung false true true true false = .verkaufsauftrag ∧
    einordnung1088 .wortlaut false true false true true = .gewalthaber ∧ einordnung1088 .rechtsprechung false true false true true = .vertragEigenerArt := by
  decide

/-! ## Schutz des redlichen Dritten (§ 1088 Satz 2) -/

/-- § 1088 Satz 2: Die zum Verkauf anvertraute Sache kann dem Dritten, der sie vom Übernehmer redlicherweise an sich gebracht hat, in keinem Falle abgefordert werden. `ja`: Die Abforderung ist nach Satz 2 ausgeschlossen; `nein`: Satz 2 schließt sie nicht aus (keine Aussage); `offen`: Die Redlichkeit steht nicht fest. -/
def ausgeschlossen1088 (redlichErworben : Wertung) : Wertung := redlichErworben

/-- **Befund (§ 1088 Satz 2):** Hat der Dritte redlich erworben, ist die Abforderung ausgeschlossen. -/
theorem redlicher_dritter_geschuetzt : ausgeschlossen1088 .ja = .ja := by decide

/-- **Befund (§ 1088 Satz 2):** Hat der Dritte nicht redlich erworben, schließt Satz 2 die Abforderung nicht aus; das heißt nicht, dass sie zusteht. -/
theorem unredlicher_dritter_nicht_erfasst : ausgeschlossen1088 .nein = .nein ∧ ausgeschlossen1088 .offen = .offen := by decide

/-! ## Gerichtliche Verkäufe (§ 1089) -/

/-- Art des gerichtlichen Verkaufs. -/
inductive GerichtlicherVerkauf where
  /-- Zwangsversteigerung (exekutiver Verkauf). -/
  | zwangsversteigerung
  /-- Anderer gerichtlicher Verkauf (etwa Feilbietung bei der Teilung). -/
  | andere
  deriving DecidableEq, Repr

/-- Lesart zu § 1089: Wortlaut oder mit RS0003681. -/
inductive LesartGerichtlicherVerkauf where
  /-- Die Vorschriften über Verträge und Kauf gelten bei gerichtlichen Verkäufen in der Regel. -/
  | wortlaut
  /-- Nicht bei der Zwangsversteigerung (kein Kaufvertrag). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1089: Gelten die Vorschriften über Verträge und den Kaufvertrag in der Regel? `eigeneAnordnung`: Das Gesetz oder die Gerichtsordnung enthält eine eigene Anordnung (dann gilt die Regel nicht). -/
def kaufvorschriften1089 (l : LesartGerichtlicherVerkauf) (v : GerichtlicherVerkauf) (eigeneAnordnung : Bool) : Bool :=
  !eigeneAnordnung &&
    match l, v with
    | .rechtsprechung, .zwangsversteigerung => false
    | _, _ => true

/-- **Befund (§ 1089):** Eine eigene Anordnung des Gesetzes oder der Gerichtsordnung verdrängt die Regel. -/
theorem eigene_anordnung_verdraengt (l : LesartGerichtlicherVerkauf) (v : GerichtlicherVerkauf) :
    kaufvorschriften1089 l v true = false := by
  cases l <;> cases v <;> decide

/-- **Befund (Spannung zu § 1089):** Die Lesarten weichen nur bei der Zwangsversteigerung ohne eigene Anordnung ab. -/
theorem lesarten_gerichtlicher_verkauf_weichen_nur_ab (v : GerichtlicherVerkauf) (a : Bool)
    (h : kaufvorschriften1089 .wortlaut v a ≠ kaufvorschriften1089 .rechtsprechung v a) :
    v = .zwangsversteigerung ∧ a = false := by
  cases v <;> cases a <;> simp_all [kaufvorschriften1089]

/-- Beispiel (Nicht-Leerheit): Bei einem anderen gerichtlichen Verkauf gelten die Kaufvorschriften in beiden Lesarten; bei der Zwangsversteigerung nur nach dem Wortlaut. -/
theorem gerichtlicher_verkauf_beispiele :
    kaufvorschriften1089 .wortlaut .andere false = true ∧ kaufvorschriften1089 .rechtsprechung .andere false = true ∧
    kaufvorschriften1089 .wortlaut .zwangsversteigerung false = true ∧ kaufvorschriften1089 .rechtsprechung .zwangsversteigerung false = false := by
  decide

end AustrianLawLean.ABGB.Verkaufsauftrag
