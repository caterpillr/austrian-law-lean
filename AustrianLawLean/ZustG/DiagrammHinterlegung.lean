import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ZustG.Zustellung
import AustrianLawLean.ZustG.Ersatzzustellung

/-!
# Entscheidungsbaum ‚Brief bei der Post hinterlegt: Ab wann ist er zugestellt?‘

Der Baum folgt §§ 13 Abs 2, 16, 17, 21 und 26 ZustG (`NOR40096028`, `NOR40096030`, `NOR40096031`, `NOR40096035`, `NOR40096041`), Stand 29. Dezember 2026. Zwei Bilder: eines für die Hinterlegung, eines für Übernahme durch andere und Zustellung ohne Nachweis.
Ergebnisse und Tage rechnen `ZustG.Zustellung.zustellungHinterlegung`, `ZustG.Ersatzzustellung.pruefe` und `wirksamAm` sowie `ZustG.Zustellung.zustellungOhneNachweis`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Abgeholt wird oft später, zugestellt ist der Brief schon am ersten Tag der Abholfrist (`hinterlegung_erster_tag`).

## Zweifel

* **Wann ist es zu spät?** Ob jemand „nicht rechtzeitig“ vom Zustellvorgang Kenntnis erlangt hat, ist eine Wertung. Bei der Hinterlegung genügt ein für das Rechtsmittel angemessener Zeitraum (VwGH Ra 2020/01/0144; Ro 2026/15/0002, Rn 17);
  bei der Ersatzzustellung verlangt der VwGH die ungekürzte oder nahezu ungekürzte Frist (Ra 2020/01/0144). Die Frage ist deshalb mit ‚unklar‘ sichtbar und rät, ab dem frühesten Tag zu rechnen.
* **Späte Rückkehr (§ 17 Abs 3 Satz 4):** Fällt der erste Abholtag nach der Rückkehr hinter das Ende der Abholfrist, ist offen, ob die Frist sich nach § 33 Abs 2 AVG verlängert (`abholfrist_ende_lesarten`, Issue 7).
  Das Bild endet mit ‚offen‘ und rät, mit dem frühesten Tag zu rechnen.
* **Samstag bei Zustellung ohne Nachweis:** offen (Issue 5); das Bild rät zum früheren Tag (`werktagMoSa`).

## Nicht modelliert

* Die Zustellung an Postbevollmächtigte (§ 13 Abs 2) und das Weiterwirken trotz entfernter Verständigung (§ 17 Abs 4): nur Kästen und Seite, keine Funktion.
* Ob eine Verständigung tatsächlich eingelegt wurde (Beweisfrage), ob der Zusteller Grund zur Annahme eines regelmäßigen Aufenthalts hatte, Heilung (§ 7), Vertreter, elektronische Zustellung, Zustellung nach der BAO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zustellung durch Hinterlegung als Entscheidungsbaum | `hinterlegung_wie_modell`, `ersatz_wie_modell`, `ohneNachweis_wie_modell`, `hinterlegung_jedes_blatt`

set_option autoImplicit false

namespace AustrianLawLean.ZustG.DiagrammHinterlegung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen
open Zustellung
open Ersatzzustellung

/-- Wie ist es nach der Abwesenheit weitergegangen? -/
inductive Heimkehr where
  /-- Zurück, und noch in der Abholfrist abholbar. -/
  | innerhalb
  /-- Erst am Ende der Frist: der erste Abholtag liegt nach ihrem Ende. -/
  | randlage
  /-- Erst nach Ende der Abholfrist zurück. -/
  | nachEnde
  /-- Noch immer weg. -/
  | nochWeg
  | unklar
  deriving DecidableEq, Repr

/-- Was passiert ist. -/
inductive Vorgang where
  | ersatz
  | ohneNachweis
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Fall weiß; alles darf unbekannt sein. -/
structure Lage where
  /-- Liegt ein Verständigungszettel über die Hinterlegung vor (dieses Bild gilt)? -/
  zettel : Wertung
  /-- Haben Sie die Verständigung ordnungsgemäß bekommen? -/
  verstaendigt : Wertung
  /-- Waren Sie weg und haben Sie deshalb zu spät davon erfahren? -/
  zuSpaet : Wertung
  heimkehr : Heimkehr
  /-- Nur für das zweite Bild. -/
  vorgang : Vorgang
  /-- Hat die Person eine Postvollmacht? (zweites Bild) -/
  vollmacht : Wertung
  /-- Sollte der Brief nur Ihnen selbst übergeben werden? -/
  eigeneHand : Wertung
  /-- Ist die Person, die ihn nahm, als Ersatzempfänger geeignet? -/
  geeignet : Wertung
  /-- Sind Sie schon zurück? (zweites Bild) -/
  zurueck : Wertung

inductive Blatt where
  | zweitesBild
  | keineVerstaendigung
  | ersterTag
  | rueckkehr
  | randlage
  | nachEnde
  | nochWeg
  | zweifelErster
  | zweifelErsatz
  | zweifelOhne
  | bevollmaechtigt
  | eigeneHand
  | ungeeignet
  | ersatzSofort
  | ersatzRueckkehr
  | ersatzNochWeg
  | dreiTage
  | ohneRueckkehr
  | ohneNochWeg
  | nachfragen
  deriving DecidableEq, Repr

def linkZ (n : Lean.Name) : String := docs `AustrianLawLean.ZustG.Zustellung (`AustrianLawLean.ZustG.Zustellung ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.ZustG.Ersatzzustellung (`AustrianLawLean.ZustG.Ersatzzustellung ++ n)

def heimkehrFrage : Frage Lage :=
  { id := "heim", text := "Wann sind Sie zurückgekommen?\n(Abholfrist: meist zwei Wochen)", zahl := 5
    antwort := fun i => if i = 0 then "früh genug\nzum Abholen" else if i = 1 then "erst ganz\nam Ende" else if i = 2 then "nach Ende\nder Frist" else if i = 3 then "noch\nweg" else "weiß\nnicht"
    wert := fun l => match l.heimkehr with | .innerhalb => 0 | .randlage => 1 | .nachEnde => 2 | .nochWeg => 3 | .unklar => 4
    nor := "NOR40096031", url := linkZ `zustellungHinterlegung }

def hinterlegungBaum : Baum Lage Blatt :=
  .fragen2 "zettel" "Haben Sie einen Zettel: Ihr Brief\nliegt zur Abholung bereit?" Lage.zettel "NOR40096031" (linkZ `zustellungHinterlegung) .nachfragen
    (.fragen2 "verst" "War der Zettel im Briefkasten,\nan der Tür oder bei Ihnen?" Lage.verstaendigt "NOR40096031" (linkZ `hinterlegung_ohne_verstaendigung_wirkungslos) .nachfragen
      (.fragen3 "weg" "Waren Sie so lange weg, dass Ihnen\nvon der Frist viel fehlt?" Lage.zuSpaet "NOR40096031" (linkZ `zustellungHinterlegung)
        (.frage heimkehrFrage fun i => .blatt (match i with | ⟨0, _⟩ => .rueckkehr | ⟨1, _⟩ => .randlage | ⟨2, _⟩ => .nachEnde | ⟨3, _⟩ => .nochWeg | ⟨_, _⟩ => .nachfragen))
        (.blatt .ersterTag) (.blatt .zweifelErster))
      (.blatt .keineVerstaendigung))
    (.blatt .zweitesBild)

def vorgangFrage : Frage Lage :=
  { id := "vorgang", text := "Was ist passiert?", zahl := 3
    antwort := fun i => if i = 0 then "jemand anderer\nhat ihn genommen" else if i = 1 then "er lag ohne\nUnterschrift da" else "anderes"
    wert := fun l => match l.vorgang with | .ersatz => 0 | .ohneNachweis => 1 | .unklar => 2
    nor := "NOR40096041", url := linkE `zustellungDurchErsatz }

def ersatzBaum : Baum Lage Blatt :=
  .fragen2 "vollmacht" "Hat die Person eine Postvollmacht\nbeim Zustelldienst?" Lage.vollmacht "NOR40096028" (linkZ `ersatzempfaengerZulaessig) .nachfragen
    (.blatt .bevollmaechtigt)
    (.fragen2 "eigen" "Sollte nur Ihnen selbst zugestellt\nwerden? (eigenhändig, RSa)" Lage.eigeneHand "NOR40096035" (linkZ `ersatzempfaengerZulaessig) .nachfragen
      (.blatt .eigeneHand)
      (.fragen2 "geeignet" "Erwachsen und bei Ihnen wohnend,\nIhr Arbeitnehmer oder Chef? Wer nicht\nbei Ihnen im Haushalt lebt, muss\nden Brief auch nehmen wollen." Lage.geeignet "NOR40096030" (linkE `Ersatzempfaenger.geeignet) .nachfragen
        (.fragen3 "eweg" "Waren Sie weg und hatten deshalb\nnicht mehr fast die ganze Frist?" Lage.zuSpaet "NOR40096030" (linkE `wirksamAm)
          (.fragen2 "ezurueck" "Sind Sie inzwischen zurück?" Lage.zurueck "NOR40096030" (linkE `wirksamAm) .nachfragen (.blatt .ersatzRueckkehr) (.blatt .ersatzNochWeg))
          (.blatt .ersatzSofort) (.blatt .zweifelErsatz))
        (.blatt .ungeeignet)))

def ohneNachweisBaum : Baum Lage Blatt :=
  .fragen3 "oweg" "Waren Sie so lange weg, dass Ihnen\nvon der Frist viel fehlt?" Lage.zuSpaet "NOR40096041" (linkZ `zustellungOhneNachweis)
    (.fragen2 "ozurueck" "Sind Sie inzwischen zurück?" Lage.zurueck "NOR40096041" (linkZ `zustellungOhneNachweis) .nachfragen (.blatt .ohneRueckkehr) (.blatt .ohneNochWeg))
    (.blatt .dreiTage) (.blatt .zweifelOhne)

def andereBaum : Baum Lage Blatt :=
  .frage vorgangFrage fun i =>
    match i with
    | ⟨0, _⟩ => ersatzBaum
    | ⟨1, _⟩ => ohneNachweisBaum
    | ⟨_, _⟩ => .blatt .nachfragen

def Blatt.kasten : Blatt → Kasten
  | .zweitesBild => ⟨"zweites", "Siehe das zweite Bild: Übernahme\ndurch andere oder Brief ohne\nUnterschrift.", .ende, "NOR40096041", linkE `zustellungDurchErsatz⟩
  | .zweifelErster => ⟨"zw-erster", "Offen: Rechnen Sie ab dem ersten Tag\nder Abholfrist und handeln Sie sofort.", .ende, "NOR40096031", linkZ `zustellungHinterlegung⟩
  | .zweifelErsatz => ⟨"zw-ersatz", "Offen: Rechnen Sie ab dem Tag, an dem\ndie Person den Brief genommen hat.", .ende, "NOR40096030", linkE `wirksamAm⟩
  | .zweifelOhne => ⟨"zw-ohne", "Offen: Rechnen Sie ab dem dritten\nWerktag nach der Aufgabe.", .ende, "NOR40096041", linkZ `zustellungOhneNachweis⟩
  | .bevollmaechtigt => ⟨"vollm", "Meist zugestellt wie an Sie selbst,\nam Tag der Übernahme. Nicht, wenn das\nKuvert Bevollmächtigte ausschließt.", .ende, "NOR40096028", linkZ `ersatzempfaengerZulaessig⟩
  | .keineVerstaendigung => ⟨"keine", "Ohne Verständigung wirkt die\nHinterlegung nicht. Ein später entfernter\nZettel schadet ihr aber nicht: Holen Sie\nden Brief und handeln Sie früh.", .ende, "NOR40096031", linkZ `hinterlegung_ohne_verstaendigung_wirkungslos⟩
  | .ersterTag => ⟨"erster", "Zugestellt am ersten Tag der\nAbholfrist, auch wenn Sie später\nholen. Ab da zählt Ihre Frist.", .ende, "NOR40096031", linkZ `zustellungHinterlegung⟩
  | .rueckkehr => ⟨"rueck", "Zugestellt am ersten Werktag nach\nIhrer Rückkehr, an dem Sie abholen\nkonnten. Ab da zählt Ihre Frist.", .ende, "NOR40096031", linkZ `zustellungHinterlegung⟩
  | .randlage => ⟨"rand", "Offen. Rechnen Sie so, als wäre er\nschon am ersten Werktag nach Ihrer\nRückkehr zugestellt, und handeln\nSie sofort.", .ende, "NOR40096031", linkZ `abholfrist_ende_lesarten⟩
  | .nachEnde => ⟨"nachende", "Dieser Versuch hat nicht zugestellt.\nDer Brief kommt neu. Fragen Sie bei\nder Behörde nach, damit keine\nFrist verstreicht.", .ende, "NOR40096031", linkZ `zustellungHinterlegung⟩
  | .nochWeg => ⟨"nochweg", "Noch nicht zugestellt. Es kommt auf\nIhre Rückkehr an. Holen Sie den\nBrief sofort, wenn Sie zurück sind.", .ende, "NOR40096031", linkZ `zustellungHinterlegung⟩
  | .eigeneHand => ⟨"eigen-e", "Diese Übernahme wirkt zunächst nicht.\nBekommen Sie den Brief wirklich,\nkann das als Zustellung gelten.\nHandeln Sie früh.", .ende, "NOR40096035", linkE `eigene_haende_nie⟩
  | .ungeeignet => ⟨"ungeeignet", "Diese Übernahme wirkt nicht. Gibt\ndie Person Ihnen den Brief, kann er\ndann als zugestellt gelten: Handeln\nSie früh.", .ende, "NOR40096031", linkE `Ersatzempfaenger.geeignet⟩
  | .ersatzSofort => ⟨"ersatz-s", "Zugestellt an dem Tag, an dem die\nPerson ihn genommen hat.\nAb da zählt Ihre Frist.", .ende, "NOR40096031", linkE `wirksamAm⟩
  | .ersatzRueckkehr => ⟨"ersatz-r", "Zugestellt am Tag nach Ihrer\nRückkehr. Ab da zählt Ihre Frist.", .ende, "NOR40096031", linkE `wirksamAm⟩
  | .ersatzNochWeg => ⟨"ersatz-w", "Noch nicht zugestellt. Am Tag nach\nIhrer Rückkehr beginnt die Frist.", .ende, "NOR40096031", linkE `wirksamAm⟩
  | .dreiTage => ⟨"drei", "Gilt am dritten Werktag nach der\nAufgabe als zugestellt. Ob der Samstag\nzählt, ist offen: Rechnen Sie mit\ndem früheren Tag.", .ende, "NOR40096041", linkZ `zustellungOhneNachweis⟩
  | .ohneRueckkehr => ⟨"ohne-r", "Zugestellt am Tag nach Ihrer\nRückkehr, nie früher als sonst.\nAb da zählt Ihre Frist.", .ende, "NOR40096041", linkZ `zustellungOhneNachweis⟩
  | .ohneNochWeg => ⟨"ohne-w", "Noch nicht zugestellt. Erst nach\nIhrer Rückkehr beginnt die Frist.", .ende, "NOR40096041", linkZ `zustellungOhneNachweis⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Fragen Sie bei der Behörde\nnach dem Zustellnachweis und rechnen\nSie mit dem frühesten Tag.", .ende, "NOR40096031", linkZ `zustellungHinterlegung⟩

def hinterlegungDiagramm : Diagramm :=
  zeichnen "Brief bei der Post hinterlegt: ab wann zugestellt?\nUnsicher bei einer Frage? Rechnen Sie mit dem frühesten Tag." Blatt.kasten hinterlegungBaum

def andereDiagramm : Diagramm :=
  zeichnen "Jemand anderer hat den Brief, oder er lag einfach da\nUnsicher bei einer Frage? Rechnen Sie mit dem frühesten Tag." Blatt.kasten andereBaum

/-! ## Vergleich mit dem Modell -/

/-- Lage nach Hinterlegung. -/
def lageH (verstaendigt zuSpaet : Bool) (h : Heimkehr) : Lage :=
  ⟨.ja, .ofBool verstaendigt, .ofBool zuSpaet, h, .unklar, .nein, .nein, .nein, .nein⟩

/-- **Satz:** Für jede Hinterlegung stimmt der Weg im Bild mit `zustellungHinterlegung` überein: ohne Verständigung nicht zugestellt, ohne Verspätung am ersten Tag, bei fortdauernder Abwesenheit noch nicht,
    nach Rückkehr am ersten Werktag danach, wenn er in der Abholfrist liegt, sonst nicht (nach der ersten Lesart). -/
theorem hinterlegung_wie_modell (k : Kalender) (b r : Tag) (n : Nat) :
    (auswerten (lageH false false .innerhalb) hinterlegungBaum = .keineVerstaendigung ∧
      zustellungHinterlegung k { beginn := b, verstaendigungOk := false, abholfristTage := n, rueckkehr := .keine } = .nichtZugestellt) ∧
    (auswerten (lageH true false .innerhalb) hinterlegungBaum = .ersterTag ∧
      zustellungHinterlegung k { beginn := b, abholfristTage := n, rueckkehr := .keine } = .zugestellt b) ∧
    (auswerten (lageH true true .nochWeg) hinterlegungBaum = .nochWeg ∧
      zustellungHinterlegung k { beginn := b, abholfristTage := n, rueckkehr := .andauernd } = .nochNichtZugestellt) ∧
    (auswerten (lageH true true .innerhalb) hinterlegungBaum = .rueckkehr ∧
      zustellungHinterlegung k { beginn := b, abholfristTage := n, rueckkehr := .zurueckAm r } =
        (if verschiebe k maxVerschiebung (max b (r + 1)) ≤ b + n - 1 then .zugestellt (verschiebe k maxVerschiebung (max b (r + 1))) else .nichtZugestellt)) := by
  refine ⟨⟨rfl, ?_⟩, ⟨rfl, ?_⟩, ⟨rfl, ?_⟩, ⟨rfl, ?_⟩⟩ <;> simp [zustellungHinterlegung, Hinterlegung.abholfristEnde] <;> rfl

/-- **Befund:** Ohne Abwesenheit ist am ersten Tag der Abholfrist zugestellt, gleich wann abgeholt wird; die zweiwöchige Frist des Rechtsmittels endet dann nicht vor dem 14. Tag danach. -/
theorem hinterlegung_erster_tag (k : Kalender) (b : Tag) :
    zustellungHinterlegung k { beginn := b, rueckkehr := .keine } = .zugestellt b ∧ b + 14 ≤ fristEndeWochen k b 2 :=
  ⟨hinterlegung_beginnt_am_ersten_tag k b 14, verschiebe_nie_frueher k _ _⟩

/-- **Satz:** Die Lage am Rand ist offen: Am 31. Dezember 2026 zurückgekommen, sagt die eine Lesart der Abholfrist ‚nicht zugestellt‘, die andere ‚zugestellt am 4. Jänner‘. -/
theorem hinterlegung_randlage :
    auswerten (lageH true true .randlage) hinterlegungBaum = .randlage ∧
    auswerten (lageH true true .nachEnde) hinterlegungBaum = .nachEnde ∧
    zustellungHinterlegung kalender2026 { beginn := tagNr 2026 12 18, rueckkehr := .zurueckAm (tagNr 2026 12 31) } = .nichtZugestellt ∧
    zustellungHinterlegung kalender2026 { beginn := tagNr 2026 12 18, abholfristTage := 18, rueckkehr := .zurueckAm (tagNr 2026 12 31) } = .zugestellt (tagNr 2027 1 4) := by
  refine ⟨rfl, rfl, ?_, ?_⟩ <;> decide +kernel

/-- Lage für das zweite Bild. -/
def lageA (v : Vorgang) (eigen geeignet zuSpaet zurueck : Bool) : Lage :=
  ⟨.nein, .nein, .ofBool zuSpaet, .unklar, v, .nein, .ofBool eigen, .ofBool geeignet, .ofBool zurueck⟩

/-- Die Antwort ‚geeignet‘ und ‚eigene Hände‘ aus dem Fall des Modells. -/
def lageFall (f : Fall) : Lage :=
  lageA .ersatz (decide (f.art = .eigeneHaende)) f.person.geeignet false false

/-- **Satz:** Die Fragen nach eigenen Händen und geeigneter Person folgen `pruefe`: Führt der Baum zu ‚Diese Übernahme wirkt zunächst nicht‘ (eigene Hände) oder ‚wirkt nicht‘ (ungeeignet), lehnt `pruefe` ab; lässt `pruefe` zu, führt
    der Baum zu ‚zugestellt am Tag der Übernahme‘. Nicht im Bild: regelmäßiger Aufenthalt und die Ausschlüsse beim Zustelldienst. -/
theorem ersatz_wie_modell (m : Massstab) (f : Fall) :
    (auswerten (lageFall f) andereBaum = .eigeneHand → pruefe m f = .unzulaessig .artSchliesstAus) ∧
    (pruefe m f = .zulaessig → auswerten (lageFall f) andereBaum = .ersatzSofort) := by
  have hb : f.person.geeignet = true ∨ f.person.geeignet = false := by cases f.person.geeignet <;> simp
  have h1 : auswerten (lageFall f) andereBaum =
      (if f.art = .eigeneHaende then .eigeneHand else if f.person.geeignet then .ersatzSofort else .ungeeignet) := by
    by_cases he : f.art = .eigeneHaende <;> rcases hb with g | g <;> simp [lageFall, lageA, he, g] <;> rfl
  refine ⟨?_, ?_⟩
  · intro h
    rw [h1] at h
    by_cases he : f.art = .eigeneHaende
    · exact eigene_haende_nie m f he
    · rcases hb with g | g <;> simp [he, g] at h
  · intro h
    have hz := (zulaessig_gdw m f).mp h
    have he : f.art ≠ .eigeneHaende := by
      intro he
      rw [eigene_haende_nie m f he] at h
      cases h
    rw [h1]
    simp [he, hz.2.2.1]

/-- **Satz:** Der Tag der Zustellung bei der Übernahme: ohne Abwesenheit mit der Übernahme, nach der Rückkehr am Tag danach, bei fortdauernder Abwesenheit noch nicht. -/
theorem ersatz_tage (u r : Tag) :
    auswerten (lageA .ersatz false true false false) andereBaum = .ersatzSofort ∧ wirksamAm u .keine = .zugestellt u ∧
    auswerten (lageA .ersatz false true true true) andereBaum = .ersatzRueckkehr ∧ wirksamAm u (.zurueckAm r) = .zugestellt (max u (r + 1)) ∧
    auswerten (lageA .ersatz false true true false) andereBaum = .ersatzNochWeg ∧ wirksamAm u .andauernd = .nochNichtZugestellt := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz:** Ohne Nachweis gilt nach dem Modell der dritte Werktag; der Samstag mitgezählt ist nie später als ohne ihn (am Beispiel Freitag 11. Dezember 2026). -/
theorem ohneNachweis_wie_modell :
    auswerten (lageA .ohneNachweis false false false false) andereBaum = .dreiTage ∧
    auswerten (lageA .ohneNachweis false false true true) andereBaum = .ohneRueckkehr ∧
    auswerten (lageA .ohneNachweis false false true false) andereBaum = .ohneNochWeg ∧
    zustellungOhneNachweis (werktagMoSa kalender2026) (tagNr 2026 12 11) .keine = .zugestellt (tagNr 2026 12 15) ∧
    zustellungOhneNachweis (fun t => werktagMoSa kalender2026 t && decide (wtNr t ≠ 5)) (tagNr 2026 12 11) .keine = .zugestellt (tagNr 2026 12 16) := by
  refine ⟨rfl, rfl, rfl, ?_, ?_⟩ <;> decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem hinterlegung_jedes_blatt :
    [(⟨.nein, .nein, .nein, .unklar, .unklar, .nein, .nein, .nein, .nein⟩ : Lage), lageH false false .innerhalb, lageH true false .innerhalb, lageH true true .innerhalb, lageH true true .randlage,
      lageH true true .nachEnde, lageH true true .nochWeg, lageH true true .unklar, ⟨.ja, .ja, .offen, .unklar, .unklar, .nein, .nein, .nein, .nein⟩].map (auswerten · hinterlegungBaum) =
      [.zweitesBild, .keineVerstaendigung, .ersterTag, .rueckkehr, .randlage, .nachEnde, .nochWeg, .nachfragen, .zweifelErster] ∧
    [lageA .ersatz true false false false, lageA .ersatz false false false false, lageA .ersatz false true false false, lageA .ersatz false true true true,
      lageA .ersatz false true true false, lageA .ohneNachweis false false false false, lageA .ohneNachweis false false true true,
      lageA .ohneNachweis false false true false, lageA .unklar false false false false, ⟨.nein, .nein, .offen, .unklar, .ersatz, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .offen, .unklar, .ohneNachweis, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .unklar, .ersatz, .ja, .nein, .nein, .nein⟩].map (auswerten · andereBaum) =
      [.eigeneHand, .ungeeignet, .ersatzSofort, .ersatzRueckkehr, .ersatzNochWeg, .dreiTage, .ohneRueckkehr, .ohneNochWeg, .nachfragen, .zweifelErsatz, .zweifelOhne, .bevollmaechtigt] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem hinterlegung_offen_sichtbar : offeneGezeichnet Blatt.kasten [hinterlegungBaum, andereBaum] = true := by decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem hinterlegung_anfang :
    (hinterlegungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["zettel"] ∧
    (andereDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vorgang"] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem hinterlegung_verlinkt : alleKnotenVerlinkt hinterlegungDiagramm = true ∧ alleKnotenVerlinkt andereDiagramm = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem hinterlegung_wohlgeformt : hinterlegungDiagramm.Wohlgeformt ∧ andereDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.ZustG.DiagrammHinterlegung
