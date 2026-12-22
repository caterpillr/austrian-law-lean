import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren

/-!
# Vorkaufsrecht und Differenzbetrag der Bauvereinigung (§§ 15g, 15i WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 15g (`NOR40216881`), § 15i (`NOR40244836`).

Zitate:
* **§ 15g WGG:**
  * § 15g Abs 1 Satz 1: „Der Bauvereinigung steht im Fall einer nachträglichen Übertragung von Wohnungen und Geschäftsräumlichkeiten gemäß § 15b in das Eigentum (Miteigentum, Wohnungseigentum) ein Vorkaufsrecht zu, das im Grundbuch einzuverleiben ist und dessen Rechtsfolgen im Kaufvertrag zu erläutern sind.“
  * § 15g Abs 1 Satz 2: „Das Vorkaufsrecht zum Kaufpreis gemäß Abs. 2 Z 2 darf ohne Zustimmung der Bauvereinigung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages nicht gelöscht werden.“
  * § 15g Abs 1 Satz 3: „Es erlischt entweder nach Leistung des Differenzbetrages gemäß Abs. 2 oder spätestens nach fünfzehn Jahren.“
  * § 15g Abs 2 Satz 1: „Der Eigentümer hat im Fall einer (Weiter-)Übertragung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages den Differenzbetrag, der sich aus dem Vergleich“
  * § 15g Abs 2 Z 1: „des dem Käufer bekanntzugebenden Verkehrswerts im Zeitpunkt des schriftlichen Angebots der Bauvereinigung gemäß § 15e Abs. 1 oder § 15c lit. b (des vom Gericht ermittelten Verkehrswerts gemäß § 15d Abs. 2) mit“
  * § 15g Abs 2 Z 2: „dem vereinbarten (§ 15d Abs. 1) oder festgesetzten (§ 15d Abs. 2 und § 15e Abs. 2) Kaufpreis ergibt, an die Bauvereinigung zu leisten.“
  * § 15g Abs 2 Schlussteil: „Bei nachträglicher Übertragung in das Eigentum (Miteigentum, Wohnungseigentum) gemäß § 15b, auf welche die Vorschriften der § 15c bis § 15f nicht anwendbar sind, ist unter Z 1 der dem Käufer bekanntzugebende Verkehrswert im Zeitpunkt des Abschlusses des Kaufvertrages zu verstehen, sowie unter Z 2 der vereinbarte Kaufpreis.“
  * § 15g Abs 3 Satz 1: „Als (Weiter-)Übertragung gemäß Abs. 1 und 2 gelten alle Rechtsgeschäfte unter Lebenden, ausgenommen die Übertragung des Eigentums oder des Mindestanteils oder des Anteils am Mindestanteil (§ 5 WEG 2002) an den Ehegatten, den eingetragenen Partner, Verwandte in gerader Linie, einschließlich der Wahlkinder oder Geschwister, sowie den Lebensgefährten.“
  * § 15g Abs 3 Satz 2: „Lebensgefährte im Sinne dieser Bestimmung ist, wer mit dem veräußernden Wohnungseigentümer seit mindestens drei Jahren in der Wohnung in einer in wirtschaftlicher Hinsicht gleich einer Ehe oder eingetragenen Partnerschaft eingerichteten Haushaltsgemeinschaft lebt.“
  * § 15g Abs 4: „Einwendungen gegen die Höhe des dem Differenzbetrag gem. § 15g Abs. 2 zugrunde gelegten Verkehrswerts gem. § 15g Abs. 2 Z 1 sind binnen sechs Monaten nach dessen Vorschreibung gerichtlich (Gemeinde, § 39 MRG) geltend zu machen.“
* **§ 15i WGG:**
  * § 15i Abs 1 Satz 1: „Der Bauvereinigung steht im Fall einer Übertragung von Wohnungen und Geschäftsräumlichkeiten gemäß den §§ 15 und 15a in das Eigentum (Miteigentum, Wohnungseigentum) ein Vorkaufsrecht zu, das im Grundbuch einzuverleiben ist und dessen Rechtsfolgen im Kaufvertrag zu erläutern sind.“
  * § 15i Abs 1 Satz 2: „Das Vorkaufsrecht zum Kaufpreis gemäß Abs. 2 Z 2 darf ohne Zustimmung der Bauvereinigung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages nicht gelöscht werden.“
  * § 15i Abs 1 Satz 3: „Es erlischt entweder nach Leistung des Differenzbetrages gemäß Abs. 2 oder spätestens nach fünfzehn Jahren.“
  * § 15i Abs 2 Satz 1: „Der Eigentümer hat im Fall einer (Weiter-)Übertragung binnen fünfzehn Jahren nach Abschluss des Kaufvertrages den Differenzbetrag, der sich aus dem Vergleich“
  * § 15i Abs 2 Z 1: „des dem Käufer bekanntzugebenden Verkehrswerts im Zeitpunkt des Vertragsabschlusses (des vom Gericht ermittelten Verkehrswerts gemäß § 15a Abs. 2) mit“
  * § 15i Abs 2 Z 2: „dem gemäß § 15 oder § 15a vereinbarten oder gemäß § 15a Abs. 2 festgesetzten Kaufpreis ergibt, an die Bauvereinigung zu leisten.“
  * § 15i Abs 3 Satz 1: „Als (Weiter-)Übertragung gemäß Abs. 1 und 2 gelten alle Rechtsgeschäfte unter Lebenden, ausgenommen die Übertragung des Eigentums oder des Mindestanteils oder des Anteils am Mindestanteil (§ 5 WEG 2002) an den Ehegatten, den eingetragenen Partner, Verwandte in gerader Linie, einschließlich der Wahlkinder oder Geschwister, sowie den Lebensgefährten.“
  * § 15i Abs 3 Satz 2: „Lebensgefährte im Sinne dieser Bestimmung ist, wer mit dem veräußernden Wohnungseigentümer seit mindestens drei Jahren in der Wohnung in einer in wirtschaftlicher Hinsicht gleich einer Ehe oder eingetragenen Partnerschaft eingerichteten Haushaltsgemeinschaft lebt.“
  * § 15i Abs 4: „Einwendungen gegen die Höhe des dem Differenzbetrag gemäß Abs. 2 zugrunde gelegten Verkehrswerts gemäß Abs. 2 Z 1 sind binnen sechs Monaten nach dessen Vorschreibung gerichtlich (Gemeinde, § 39 MRG) geltend zu machen.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §15g“ (1 Treffer), „WGG §15i“ (0). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0131375** (`ECLI:AT:OGH0002:2017:RS0131375`, 5Ob27/17g; 2017-04-04): »Ein Vorkaufsrecht nach § 15g WGG kann sich immer nur auf Anteile derjenigen Liegenschaft erstrecken, auf der die Baulichkeit errichtet ist« (`VorkaufsrechtDifferenzbetrag.erstrecktSich`; schließt andere Anteile aus, sagt aber nichts Hinreichendes.)

## Spannungen

**Wortlautfragen:**
* Abs 2 Satz 1 verlangt den Differenzbetrag bei jeder (Weiter-)Übertragung binnen fünfzehn Jahren, Abs 1 Satz 3 lässt das Vorkaufsrecht nach der Leistung erlöschen; ob eine zweite Übertragung erneut zahlungspflichtig ist, sagt der Text nicht.
* Abs 3 bestimmt, was bei Rechtsgeschäften unter Lebenden als Weiterübertragung gilt; über Erwerbe von Todes wegen sagt er nichts.
* „Verwandte in gerader Linie, einschließlich der Wahlkinder oder Geschwister“: gelesen als Aufzählung mit Wahlkindern und Geschwistern.

## Befunde

* **Zwei Bezugszeitpunkte (`wertzeitpunkt_unterscheidet_die_faelle`):** Bei § 15g mit anwendbaren §§ 15c bis 15f zählt der Verkehrswert beim Angebot, sonst und bei § 15i beim Vertragsabschluss.
* **Ende (`nach_fuenfzehn_jahren_kein_betrag`):** Nach fünfzehn Jahren ordnet Abs 2 keinen Differenzbetrag an.

**Annahmen:** Beträge in Cent; liegt der Verkehrswert nicht über dem Kaufpreis, ist der Differenzbetrag null. Fünfzehn Jahre und drei Jahre sind Zeitablauf (keine Verschiebung). Die Einwendungsfrist des Abs 4 rückt nach der Verfahrens- oder der Zivilrechtsregel; wo beide verschiedene Tage geben, bleibt das Ende offen. Ob ein Verkehrswert gerichtlich ermittelt wurde, ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 73 Mutanten, 56 gültig, 56 getötet, 0 überlebt, 17 ungültig. `VorkaufsrechtDifferenzbetrag.einwendungRechtzeitig` mit eigenem Mutanten geprüft (getötet).

## Nicht modelliert

* Die Voraussetzungen der Übertragung selbst (§§ 15, 15a, 15b bis 15f; siehe `WGG.Eigentum` und `WGG.WohnungseigentumPreis`), der Grundbuchsakt und die Löschung nach Ablauf.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15g, 15i WGG, OGH RS0131375 | `wertzeitpunkt_unterscheidet_die_faelle`, `differenz_null_genau_ohne_wertsteigerung`, `nach_fuenfzehn_jahren_kein_betrag`, `lebensgefaehrte_grenzen`, `grenztag_fuenfzehn`

namespace AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)

/-! ## Gemeinsamer Baustein: §§ 15g und 15i -/

/-- Wie das Eigentum erworben wurde. § 15g Abs 1 betrifft die nachträgliche Übertragung nach § 15b (anwendbar15cBis15f: ob die §§ 15c bis
    15f auf sie anwendbar sind, § 15g Abs 2 Schlussteil), § 15i Abs 1 die Übertragung nach §§ 15 und 15a. -/
inductive Erwerb where
  | nachtraeglich15b (anwendbar15cBis15f : Bool)
  | sofort15oder15a
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Bestimmung, die das Vorkaufsrecht gibt. -/
inductive Bestimmung where
  | p15g
  | p15i
  deriving DecidableEq, Repr

/-- § 15g Abs 1 Satz 1 und § 15i Abs 1 Satz 1: welche Bestimmung der Bauvereinigung ein Vorkaufsrecht gibt; für andere Erwerbe geben
    beide nichts an.

    @key p15g/abs1/satz1 p15i/abs1/satz1 -/
def vorkaufsrechtNach : Erwerb → Option Bestimmung
  | .nachtraeglich15b _ => some .p15g
  | .sofort15oder15a => some .p15i
  | .sonstiger => none

/-- § 15g Abs 1 Satz 1 und § 15i Abs 1 Satz 1: Das Vorkaufsrecht ist im Grundbuch einzuverleiben und seine Rechtsfolgen sind im
    Kaufvertrag zu erläutern. -/
def pflichtenErfuellt (e : Erwerb) (einverleibt erlaeutert : Bool) : Option Bool :=
  (vorkaufsrechtNach e).map fun _ => einverleibt && erlaeutert

/-- RS0131375 (zu § 15g): Das Vorkaufsrecht erstreckt sich nur auf Anteile der Liegenschaft mit der Baulichkeit der übertragenen
    Objekte. Ob es sich auf solche Anteile erstreckt, sagt der Rechtssatz nicht; er schließt nur andere aus. -/
def erstrecktSich (anteilDerLiegenschaftMitBaulichkeit : Bool) : Wertung :=
  if anteilDerLiegenschaftMitBaulichkeit then .offen else .nein

/-! ## § 15g Abs 1 und § 15i Abs 1: Löschung und Erlöschen -/

/-- Das Ende der fünfzehn Jahre ab Abschluss des Kaufvertrages: Zeitablauf, kein Handeln, keine Verschiebung. -/
def fuenfzehnJahre (abschluss : Datum) : Datum := Datum.plusJahre abschluss 15

/-- § 15g Abs 1 Satz 3, § 15i Abs 1 Satz 3: Das Vorkaufsrecht erlischt nach Leistung des Differenzbetrages oder spätestens nach fünfzehn
    Jahren (am letzten Tag der fünfzehn Jahre besteht es noch).

    @key p15g/abs1/satz3 p15i/abs1/satz3 -/
def erloschen (abschluss heute : Datum) (differenzbetragGeleistet : Bool) : Bool :=
  differenzbetragGeleistet || Datum.lt (fuenfzehnJahre abschluss) heute

/-- § 15g Abs 1 Satz 2, § 15i Abs 1 Satz 2: Ohne Zustimmung der Bauvereinigung darf das Vorkaufsrecht binnen fünfzehn Jahren nicht gelöscht
    werden. Sonst sagt der Satz nichts (offen).

    @key p15g/abs1/satz2 p15i/abs1/satz2 -/
def loeschungZulaessig (abschluss heute : Datum) (zustimmungBauvereinigung : Bool) : Wertung :=
  if !zustimmungBauvereinigung && Datum.le heute (fuenfzehnJahre abschluss) then .nein else .offen

/-! ## § 15g Abs 2 und § 15i Abs 2: Differenzbetrag -/

/-- Die Verkehrswerte und der Kaufpreis in Cent. vomGericht ist der vom Gericht ermittelte Verkehrswert (§ 15d Abs 2 bzw. § 15a Abs 2),
    kaufpreisCent der vereinbarte oder festgesetzte Preis. -/
structure Werte where
  beiAngebotCent : Option Nat
  beiVertragsabschlussCent : Option Nat
  vomGerichtCent : Option Nat
  kaufpreisCent : Nat
  deriving Repr

/-- Der Zeitpunkt, auf den der Verkehrswert bezogen ist. -/
inductive Wertzeitpunkt where
  | angebot
  | vertragsabschluss
  deriving DecidableEq, Repr

/-- § 15g Abs 2 Z 1 mit Schlussteil und § 15i Abs 2 Z 1: Bezugszeitpunkt des Verkehrswerts: beim Erwerb nach § 15b mit anwendbaren §§ 15c
    bis 15f das schriftliche Angebot (§ 15e Abs 1 oder § 15c lit b), sonst bei § 15b und bei §§ 15, 15a der Vertragsabschluss.

    @key p15g/abs2/z1 p15g/abs2/s1 p15i/abs2/z1 -/
def wertzeitpunkt : Erwerb → Option Wertzeitpunkt
  | .nachtraeglich15b true => some .angebot
  | .nachtraeglich15b false | .sofort15oder15a => some .vertragsabschluss
  | .sonstiger => none

/-- § 15g Abs 2 Z 1 und § 15i Abs 2 Z 1: der maßgebliche Verkehrswert; der vom Gericht ermittelte tritt an die Stelle. -/
def verkehrswert (e : Erwerb) (w : Werte) : Option Nat :=
  match wertzeitpunkt e with
  | none => none
  | some z =>
    match w.vomGerichtCent with
    | some g => some g
    | none => match z with
      | .angebot => w.beiAngebotCent
      | .vertragsabschluss => w.beiVertragsabschlussCent

/-- § 15g Abs 2 und § 15i Abs 2: Differenzbetrag in Cent: Verkehrswert abzüglich Kaufpreis (Z 2), nie unter null; ohne Verkehrswert oder
    außerhalb beider Bestimmungen keine Zahl.

    @key p15g/abs2/satz1 p15g/abs2/z2 p15i/abs2/satz1 p15i/abs2/z2 -/
def differenzbetrag (e : Erwerb) (w : Werte) : Option Nat :=
  (verkehrswert e w).map fun v => v - w.kaufpreisCent

/-! ## § 15g Abs 3 und § 15i Abs 3: (Weiter-)Übertragung -/

/-- Art des Rechtsgeschäfts. -/
inductive Geschaeft where
  | unterLebenden
  | vonTodesWegen
  deriving DecidableEq, Repr

/-- § 15g Abs 3 Satz 1 und 2: der Erwerber bei der Weiterübertragung. Beim Lebensgefährten: Beginn der Haushaltsgemeinschaft, ob sie in der
    Wohnung besteht und ob sie wirtschaftlich gleich einer Ehe oder eingetragenen Partnerschaft eingerichtet ist (Wertung). -/
inductive Erwerber where
  | ehegatte
  | eingetragenerPartner
  | verwandtGeradeLinie
  | wahlkind
  | geschwister
  | lebensgefaehrte (seit : Datum) (inDerWohnung : Bool) (gleichEheEingerichtet : Wertung)
  | sonstiger
  deriving DecidableEq, Repr

/-- § 15g Abs 3 Satz 2, § 15i Abs 3 Satz 2: Lebensgefährte, wer seit mindestens drei Jahren in der Wohnung in einer wirtschaftlich gleich
    einer Ehe eingerichteten Haushaltsgemeinschaft lebt (drei Jahre als Zeitablauf, am dritten Jahrestag erfüllt).

    @key p15g/abs3/satz2 p15i/abs3/satz2 -/
def lebensgefaehrteErfuellt (seit uebertragung : Datum) (inDerWohnung : Bool) (gleichEheEingerichtet : Wertung) : Wertung :=
  if !inDerWohnung || !Datum.le (Datum.plusJahre seit 3) uebertragung then .nein else gleichEheEingerichtet

/-- § 15g Abs 3 Satz 1, § 15i Abs 3 Satz 1: die ausgenommene Übertragung an die genannten Angehörigen.

    @key p15g/abs3/satz1 p15i/abs3/satz1 -/
def ausgenommen (uebertragung : Datum) : Erwerber → Wertung
  | .ehegatte | .eingetragenerPartner | .verwandtGeradeLinie | .wahlkind | .geschwister => .ja
  | .lebensgefaehrte seit wohnung gleich => lebensgefaehrteErfuellt seit uebertragung wohnung gleich
  | .sonstiger => .nein

/-- § 15g Abs 3, § 15i Abs 3: Gilt das Geschäft als (Weiter-)Übertragung? Nur Rechtsgeschäfte unter Lebenden sind genannt; über Erwerbe von
    Todes wegen sagt die Definition nichts (offen). -/
def weiterUebertragung (g : Geschaeft) (an : Erwerber) (uebertragung : Datum) : Wertung :=
  match g with
  | .vonTodesWegen => .offen
  | .unterLebenden => Wertung.nicht (ausgenommen uebertragung an)

/-- Ergebnis der Prüfung der Leistungspflicht. -/
inductive Leistungspflicht where
  | leisten (cent : Nat)
  /-- Übertragung an einen Ausgenommenen. -/
  | ausgenommen
  /-- Außerhalb der fünfzehn Jahre ordnet Abs 2 nichts an. -/
  | nichtAngeordnet
  /-- Der Text regelt den Fall nicht (etwa Erwerb von Todes wegen, Weiterübertragung nach bereits geleistetem Betrag). -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 15g Abs 2 mit Abs 3 und § 15i Abs 2 mit Abs 3: Wer im Fall einer (Weiter-)Übertragung binnen fünfzehn Jahren nach Abschluss des
    Kaufvertrages wie viel an die Bauvereinigung zu leisten hat. Nach Leistung des Betrags erlischt das Vorkaufsrecht; ob eine weitere
    Übertragung dann erneut zahlungspflichtig ist, sagt der Text nicht.

    @key p15g/abs2/satz1 p15i/abs2/satz1 -/
def leistungspflicht (e : Erwerb) (w : Werte) (abschluss uebertragung : Datum) (g : Geschaeft) (an : Erwerber)
    (bereitsGeleistet : Bool) : Leistungspflicht :=
  if (vorkaufsrechtNach e).isNone then .nichtGeregelt
  else if Datum.lt (fuenfzehnJahre abschluss) uebertragung then .nichtAngeordnet
  else match weiterUebertragung g an uebertragung with
    | .nein => .ausgenommen
    | .offen => if g == .vonTodesWegen then .nichtGeregelt else .offen
    | .ja =>
      if bereitsGeleistet then .nichtGeregelt
      else match differenzbetrag e w with
        | some c => .leisten c
        | none => .offen

/-! ## § 15g Abs 4 und § 15i Abs 4: Einwendungen gegen den Verkehrswert -/

/-- § 15g Abs 4, § 15i Abs 4: Einwendungen gegen die Höhe des Verkehrswerts sind binnen sechs Monaten nach dessen Vorschreibung gerichtlich
    (Gemeinde, § 39 MRG) geltend zu machen; ob die Fristverschiebung nach der Verfahrens- oder der Zivilrechtsregel gilt, bleibt offen.

    @key p15g/abs4 p15i/abs4 -/
def einwendungsEnde (k : Fristkalender) (vorschreibung : Datum) : Ende :=
  endeZpoOderZivil k (Datum.plusMonate vorschreibung 6)

/-- Ist die Einwendung am Tag gerichtlich rechtzeitig? -/
def einwendungRechtzeitig (k : Fristkalender) (vorschreibung gerichtlich : Datum) : Wertung :=
  (einwendungsEnde k vorschreibung).rechtzeitig (Datum.toTag gerichtlich)

/-! ## Sätze -/

/-- Ein Beispiel: Verkehrswert bei Angebot 300 000, bei Vertragsabschluss 250 000, Kaufpreis 220 000 Euro. -/
def musterWerte : Werte :=
  { beiAngebotCent := some 30000000, beiVertragsabschlussCent := some 25000000, vomGerichtCent := none, kaufpreisCent := 22000000 }

/-- § 15g mit §§ 15c bis 15f rechnet ab dem Angebot, § 15g sonst und § 15i ab Vertragsabschluss; der Gerichtswert tritt an die Stelle. -/
theorem wertzeitpunkt_unterscheidet_die_faelle :
    differenzbetrag (.nachtraeglich15b true) musterWerte = some 8000000 ∧
    differenzbetrag (.nachtraeglich15b false) musterWerte = some 3000000 ∧
    differenzbetrag .sofort15oder15a musterWerte = some 3000000 ∧
    differenzbetrag .sonstiger musterWerte = none ∧
    differenzbetrag .sofort15oder15a { musterWerte with vomGerichtCent := some 27000000 } = some 5000000 ∧
    differenzbetrag .sofort15oder15a { musterWerte with beiVertragsabschlussCent := none } = none ∧
    differenzbetrag (.nachtraeglich15b true) { musterWerte with beiAngebotCent := none } = none := by decide

/-- Ein Differenzbetrag von null entsteht genau dann, wenn der Verkehrswert den Kaufpreis nicht übersteigt. -/
theorem differenz_null_genau_ohne_wertsteigerung (e : Erwerb) (w : Werte) (v : Nat) (h : verkehrswert e w = some v) :
    differenzbetrag e w = some 0 ↔ v ≤ w.kaufpreisCent := by
  simp only [differenzbetrag, h, Option.map_some, Option.some.injEq]
  omega

/-- Nach den fünfzehn Jahren verlangt Abs 2 nie einen Differenzbetrag, unabhängig von Wert, Geschäft und Erwerber. -/
theorem nach_fuenfzehn_jahren_kein_betrag (e : Erwerb) (w : Werte) (abschluss uebertragung : Datum) (g : Geschaeft) (an : Erwerber)
    (b : Bool) (h : Datum.lt (fuenfzehnJahre abschluss) uebertragung = true) (c : Nat) :
    leistungspflicht e w abschluss uebertragung g an b ≠ .leisten c := by
  unfold leistungspflicht
  cases hv : (vorkaufsrechtNach e).isNone <;> simp [h]

/-- Grenztage: Am letzten Tag der fünfzehn Jahre ist noch zu leisten und das Recht besteht, am Tag danach nicht. -/
theorem grenztag_fuenfzehn :
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2041, 3, 10⟩ .unterLebenden .sonstiger false = .leisten 3000000 ∧
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2041, 3, 11⟩ .unterLebenden .sonstiger false = .nichtAngeordnet ∧
    erloschen ⟨2026, 3, 10⟩ ⟨2041, 3, 10⟩ false = false ∧ erloschen ⟨2026, 3, 10⟩ ⟨2041, 3, 11⟩ false = true ∧
    erloschen ⟨2026, 3, 10⟩ ⟨2027, 1, 1⟩ true = true ∧
    loeschungZulaessig ⟨2026, 3, 10⟩ ⟨2041, 3, 10⟩ false = .nein ∧ loeschungZulaessig ⟨2026, 3, 10⟩ ⟨2041, 3, 11⟩ false = .offen ∧
    loeschungZulaessig ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ true = .offen := by decide +kernel

/-- Ausgenommen ist jeder genannte Angehörige; der sonstige Erwerber nicht. -/
theorem angehoerige_ausgenommen :
    ∀ a ∈ [Erwerber.ehegatte, .eingetragenerPartner, .verwandtGeradeLinie, .wahlkind, .geschwister],
      leistungspflicht (.nachtraeglich15b true) musterWerte ⟨2026, 3, 10⟩ ⟨2030, 5, 5⟩ .unterLebenden a false = .ausgenommen := by
  decide +kernel

/-- Lebensgefährte: drei Jahre am Tag genau erfüllt, einen Tag früher nicht; ohne Wohnung nicht; ungeklärte Wirtschaftsgemeinschaft offen. -/
theorem lebensgefaehrte_grenzen :
    ausgenommen ⟨2029, 4, 1⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ true .ja) = .ja ∧
    ausgenommen ⟨2029, 3, 31⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ true .ja) = .nein ∧
    ausgenommen ⟨2030, 1, 1⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ false .ja) = .nein ∧
    ausgenommen ⟨2030, 1, 1⟩ (.lebensgefaehrte ⟨2026, 4, 1⟩ true .offen) = .offen ∧
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .unterLebenden
      (.lebensgefaehrte ⟨2026, 4, 1⟩ true .offen) false = .offen := by decide +kernel

/-- Die übrigen Ausgänge: von Todes wegen, nach Leistung, außerhalb der Bestimmungen, ohne Wert. -/
theorem leistung_uebrige_ausgaenge :
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .vonTodesWegen .sonstiger false = .nichtGeregelt ∧
    leistungspflicht .sofort15oder15a musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .unterLebenden .sonstiger true = .nichtGeregelt ∧
    leistungspflicht .sonstiger musterWerte ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩ .unterLebenden .sonstiger false = .nichtGeregelt ∧
    leistungspflicht .sofort15oder15a { musterWerte with beiVertragsabschlussCent := none } ⟨2026, 3, 10⟩ ⟨2030, 1, 1⟩
      .unterLebenden .sonstiger false = .offen ∧
    weiterUebertragung .vonTodesWegen .sonstiger ⟨2030, 1, 1⟩ = .offen ∧ erstrecktSich false = .nein ∧ erstrecktSich true = .offen := by
  decide +kernel

/-- Welche Bestimmung gilt und welche Pflichten: nur mit Einverleibung und Erläuterung. -/
theorem bestimmung_und_pflichten :
    vorkaufsrechtNach (.nachtraeglich15b true) = some .p15g ∧ vorkaufsrechtNach (.nachtraeglich15b false) = some .p15g ∧
    vorkaufsrechtNach .sofort15oder15a = some .p15i ∧ vorkaufsrechtNach .sonstiger = none ∧
    pflichtenErfuellt .sofort15oder15a true true = some true ∧ pflichtenErfuellt .sofort15oder15a false true = some false ∧
    pflichtenErfuellt .sofort15oder15a true false = some false ∧ pflichtenErfuellt .sonstiger true true = none := by decide

/-- Sechs Monate: Vorschreibung 8. 5. 2026, Ende 9. 11. 2026 (der 8. 11. ist ein Sonntag). -/
theorem einwendung_fristen :
    einwendungsEnde (argKalender .offen) ⟨2026, 5, 8⟩ = .am (Datum.toTag ⟨2026, 11, 9⟩) ∧
    einwendungRechtzeitig (argKalender .offen) ⟨2026, 5, 8⟩ ⟨2026, 11, 9⟩ = .ja ∧
    einwendungRechtzeitig (argKalender .offen) ⟨2026, 5, 8⟩ ⟨2026, 11, 10⟩ = .nein ∧
    einwendungsEnde (argKalender .offen) ⟨2027, 3, 17⟩ = .am (Datum.toTag ⟨2027, 9, 17⟩) := by decide +kernel

end AustrianLawLean.WGG.VorkaufsrechtDifferenzbetrag
