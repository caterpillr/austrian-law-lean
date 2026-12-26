import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.FamZeitbG.Anspruch

/-!
# Familienzeitbonus: wer als Vater gilt, angenommene Kinder, gleichgestellte Karenz (§§ 2 und 3 FamZeitbG)

Familienzeitbonusgesetz (FamZeitbG), Gesetzesnummer 20009586. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 2 (`NOR40255878`), § 3 (`NOR40269660`), § 12 (`NOR40279694`);
§ 144 ABGB (`NOR40258355`), § 1 VKG (`NOR40178149`). § 2 Abs 5 bis 7 lauten in den Fassungen vom 1. März 2017
(`NOR40184771`), 1. Jänner 2020 (`NOR40213400`) und in der geltenden gleich; der Satz über das Pflegenehmen in
§ 3 Abs 3 stand schon in der Stammfassung (`NOR40184772`).

Ergänzt `FamZeitbG/Anspruch.lean`, das nur den leiblichen Vater mit Erwerbstätigkeit behandelt.

Zitate:
* **§ 2 Abs 1 FamZeitbG:** „Anspruch auf den Familienzeitbonus hat ein Vater (Adoptivvater, Dauerpflegevater)
  für sein Kind (Adoptivkind, Dauerpflegekind)“
* **§ 2 Abs 5 FamZeitbG:** „Eine Frau, die gemäß § 144 des Allgemeinen Bürgerlichen Gesetzbuches, JGS
  Nr. 946/1811, Elternteil ist, gilt als Vater im Sinne dieses Gesetzes. In Zweifelsfällen hat das Vorrecht auf
  den Familienzeitbonus derjenige Elternteil, der den Antrag zuerst gestellt hat, sonst derjenige Elternteil, der
  das Kind im Anspruchszeitraum nicht überwiegend betreut.“
* **§ 2 Abs 6 FamZeitbG:** „Unter dem Begriff Dauerpflege versteht man eine auf Dauer angelegte Pflege eines
  Kindes von zumindest mehr als 182 Tagen.“
* **§ 2 Abs 7 FamZeitbG:** „Als der Ausübung einer kranken- und pensionsversicherungspflichtigen Erwerbstätigkeit
  gleichgestellt gelten Zeiten der vorübergehenden Unterbrechung dieser zuvor mindestens 182 Kalendertage
  andauernden Erwerbstätigkeit zum Zwecke der Kindererziehung während Inanspruchnahme einer Karenz nach dem
  Väter-Karenzgesetz (VKG), BGBl. Nr. 651/1989, bis maximal zum Ablauf des zweiten Lebensjahres eines Kindes.“
* **§ 3 Abs 3 Satz 1 FamZeitbG:** „Der Familienzeitbonus gebührt auf Antrag, frühestens ab dem Tag der Geburt des
  Kindes, bei Adoptiv- und Pflegekindern gebührt der Bonus frühestens ab dem Tag, an dem das Kind in Pflege
  genommen wird.“
* **§ 1 Abs 1a VKG:** „Dieses Bundesgesetz gilt sinngemäß auch für das Arbeitsverhältnis einer Frau, die gemäß
  § 144 Abs. 2 und 3 des Allgemeinen bürgerlichen Gesetzbuches, JGS Nr. 946/1811, Elternteil ist.“
* **§ 144 Abs 3 ABGB:** „Auf den anderen Elternteil sind die auf den Vater und die Vaterschaft Bezug nehmenden
  Bestimmungen in diesem Gesetz und anderen bundesgesetzlichen Vorschriften sinngemäß anzuwenden.“

## Geltungsbeginn

§ 12 Abs 1 (`NOR40279694`): Das Gesetz tritt am 1. März 2017 in Kraft und ist auf Geburten nach dem 28. Februar 2017
anzuwenden. § 12 Abs 7 (Krankenhausfälle und Antragsfrist ab 1. November 2023) betrifft die hier modellierten
Sätze nicht: § 2 Abs 5 bis 7 und der Satz über das Pflegenehmen sind seit der Stammfassung gleich. `zugang` und
`erwerbErfordernis` liefern vor dem Geltungsbeginn `none`; die übrigen Funktionen rechnen nur mit Tagen ab der
Geburt und setzen eine erfasste Geburt voraus.

## Materialien

ErläutRV 1110 BlgNR 25. GP (Stammfassung), Zu Art. 1, gelesen am 25. 12. 2026:

* Dauerpflege ist ‚eine auf Dauer angelegte, nicht bloß kurzfristige, In-Pflege-Nahme eines Neugeborenen‘, auch in
  Adoptionsabsicht; ‚Krisenpflegeväter sind nicht anspruchsberechtigt.‘
* ‚Vätern gleichgestellt sind gleichgeschlechtliche Adoptiv- oder Dauerpflegemütter, die sich in der Situation
  eines Adoptiv- oder Dauerpflegevaters befinden.‘
* Der Bezug muss ‚spätestens am 91. Tag ab der Geburt‘ enden, ‚der Tag der Geburt wird bei der Frist
  mitgerechnet‘: Das stützt die Zählung der Tage 0 bis 90 in `FamZeitbG.Anspruch.imRahmen`.
* Die 182 Tage vor Bezugsbeginn werden so gerechnet, dass ‚der Tag vor dem Bezugsbeginn den ersten Tag der Frist
  darstellt‘; Beispiel der Materialien: Bezug ab 5. Jänner 2018, Zeitraum 6. Juli 2017 bis 4. Jänner 2018.
  Vom 6. Juli 2017 bis zum 4. Jänner 2018 sind es aber 183 Tage (`fenster_beispiel_materialien`): Das Modell
  rechnet die 182 Tage des Gesetzes, also ab dem 7. Juli 2017 (Spannung unten).

## Rechtsprechung

* **OGH 10 ObS 38/19i** (30. 7. 2019, ECLI:AT:OGH0002:2019:0100OBS00038.19.0730.000): Der Präsenzdienst ist der
  Erwerbstätigkeit nicht gleichgestellt; § 2 Abs 7 sieht anders als für die Karenz nach dem VKG keine
  Gleichstellung vor, eine durch Analogie zu schließende Lücke besteht nicht → `Tagesstatus.praesenzdienst`.

Zum frühesten Beginn bei angenommenen Kindern wurde keine Entscheidung gefunden (Justiz, Volltextsuche
‚Familienzeitbonus Adoptivkind‘, 5 Treffer, und ‚Familienzeitbonus Pflegekind‘, 1 Treffer, 25. 12. 2026: die
Treffer zitieren den Satz nur).

## Befunde

* **Kind erst spät in Pflege genommen (`spaete_uebernahme_kein_bonus`):** Der Bonus beginnt frühestens mit der
  Übernahme in Pflege (§ 3 Abs 3), muss aber ganz in den 91 Tagen ab der **Geburt** liegen (§ 3 Abs 2). Wird ein
  Kind erst nach Tag 63 in Pflege genommen, gibt es für keine der zulässigen Dauern (28 bis 31 Tage) einen
  Beginn. Das gilt unter der Zählung der Tage 0 bis 90; mit den Tagen 0 bis 91 läge die Grenze bei Tag 64.
* **Vorrang bei Zweifeln (`vorrecht_symmetrisch`, `vorrecht_frueherer_antrag`):** Der frühere Antrag entscheidet,
  unabhängig davon, wer das Kind betreut; erst bei gleichem Tag kommt es auf die Betreuung an.
* **Karenz (`karenz_im_fenster`, `karenz_zu_kurz_beschaeftigt`):** Im Beispiel (Bezug ab 4. Mai 2026, alle 182
  Tage in einer Karenz nach dem VKG vor dem zweiten Geburtstag, keine Leistung aus der Arbeitslosenversicherung)
  ist das Erwerbstätigkeitserfordernis mit 182 Tagen Erwerbstätigkeit davor erfüllt, mit 181 nicht. Allgemein
  zählt mit weniger als 182 Tagen davor kein Tag der Karenz.

## Spannungen

### Gleichgeschlechtliche Adoptiv- und Pflegemütter: Wortlaut nennt nur den Vater
**Art:** Materialien

**Wortlaut:** § 2 Abs 1 nennt „ein Vater (Adoptivvater, Dauerpflegevater)“, § 2 Abs 5 nur eine Frau, die nach
§ 144 ABGB Elternteil ist (`NOR40255878`).

**Materialien:** ErläutRV 1110 BlgNR 25. GP: ‚Vätern gleichgestellt sind gleichgeschlechtliche Adoptiv- oder
Dauerpflegemütter‘.

**Modell:** `giltAlsVater` antwortet für diese Frauen `offen` (für die Pflegemutter `nein`, wenn keine Dauerpflege
vorliegt), für eine andere Adoptiv- oder Pflegemutter `nein`.

### Beispiel der Materialien zählt 183 statt 182 Tage
**Art:** Materialien

**Wortlaut:** § 2 Abs 1 Z 5 „in den letzten 182 Tagen unmittelbar vor Bezugsbeginn“ (`NOR40255878`).

**Materialien:** ErläutRV 1110 BlgNR 25. GP: Bei Bezugsbeginn am 5. Jänner 2018 ende der Zeitraum ‚am 6. Juli 2017‘. Im KBGG-Teil
rechnen dieselben Erläuterungen die 182 Tage vor dem 5. Jänner 2018 selbst bis zum 7. Juli 2017.

**Modell:** 182 Tage, erster Tag 7. Juli 2017 (`fensterAnfang`); ein Tag ohne Erwerbstätigkeit am 6. Juli 2017
zählt nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 144 ABGB nennt in der geltenden Fassung neben der Frau eine ‚andere Person‘ als anderen Elternteil; § 2 Abs 5
  nennt nur die Frau. Nach § 144 Abs 3 ABGB sind die auf den Vater Bezug nehmenden Bestimmungen anderer
  Bundesgesetze auf den anderen Elternteil sinngemäß anzuwenden; das spricht für ein Ja. Dagegen steht, dass § 2
  Abs 5 nur die Frau nennt. Entscheidung dazu wurde keine gesucht; das Modell antwortet `offen` (Lesart).
* „bis maximal zum Ablauf des zweiten Lebensjahres“: Ob der zweite Geburtstag selbst noch dazugehört, hängt daran,
  ob das Lebensjahr mit Beginn oder mit Ablauf des Geburtstags vollendet ist (`Grundlagen/Lebensalter.lean`): an
  diesem Tag `offen`, davor gleichgestellt, danach nicht.

## Annahmen

* Wer beim Vorrang „überwiegend betreut“, ist eine Wertung je Elternteil.
* „zuerst gestellt“ (§ 2 Abs 5) wird nach Tagen verglichen; zwei Anträge am selben Tag gelten als gleichzeitig.
* Ob eine Pflege „auf Dauer angelegt“ ist, ist eine Wertung; ihre geplante Länge ist eine Tatsache in Tagen.
* Ob die Karenz eine nach dem VKG ist und wie lange man davor erwerbstätig war, sind Tatsachen. `Tagesstatus.karenzVKG` setzt voraus,
  dass die Karenz die Erwerbstätigkeit nur vorübergehend unterbricht (§ 2 Abs 7; aufrechtes Dienstverhältnis, Rückkehr).

## Nicht modelliert

* § 2 Abs 1 letzter Satz (Verweis auf § 2 Abs 1 letzter Absatz KBGG).
* Dass nach den Materialien nur ein Neugeborenes in Pflege genommen sein kann: Der Wortlaut verlangt das nicht,
  die 91 Tage ab der Geburt begrenzen das Alter ohnehin.
* Die Karenz nach dem MSchG der Mutter (§ 2 Abs 7 nennt nur das VKG; für die Frau nach § 144 ABGB gilt das VKG
  nach § 1 Abs 1a VKG sinngemäß) und ob eine vereinbarte Karenz die Voraussetzungen des VKG erfüllt.
* Geburten vor dem 1. März 2017 (§ 12 Abs 1): `zugang` liefert `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 5 bis 7, § 3 Abs 3 Satz 1 FamZeitbG, § 144 Abs 3 ABGB, § 1 Abs 1a VKG, 10 ObS 38/19i | `spaete_uebernahme_kein_bonus`, `vorrecht_symmetrisch`, `karenz_im_fenster`

namespace AustrianLawLean.FamZeitbG.Personenkreis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.FamZeitbG.Anspruch

/-! ## § 2 Abs 1, 5 und 6: Wer als Vater gilt -/

/-- Die Person, die den Bonus beantragt, nach ihrem Verhältnis zum Kind. -/
inductive Rolle where
  /-- Leiblicher Vater. -/
  | leiblicherVater
  /-- Adoptivvater. -/
  | adoptivvater
  /-- Mann, der das Kind in Pflege hat. -/
  | pflegevater
  /-- Frau, die nach § 144 ABGB Elternteil ist. -/
  | frauElternteil144
  /-- Andere Person, die nach § 144 Abs 2 ABGB anderer Elternteil ist (weder Mann noch Frau). -/
  | anderePersonElternteil144
  /-- Adoptivmutter; `gleichgeschlechtlich` heißt: in der Lage, die die Materialien nennen. -/
  | adoptivmutter (gleichgeschlechtlich : Bool)
  /-- Frau, die das Kind in Pflege hat; `gleichgeschlechtlich` wie oben. -/
  | pflegemutter (gleichgeschlechtlich : Bool)
  /-- Die Frau, die das Kind geboren hat. -/
  | geburtsmutter
  deriving DecidableEq, Repr

/-- Eine Pflege im Sinn des § 2 Abs 6. -/
structure Pflege where
  /-- Geplante Länge der Pflege in Tagen. -/
  geplanteTage : Nat
  /-- „auf Dauer angelegte Pflege“ (Wertung). -/
  aufDauer : Wertung
  /-- Krisenpflege (nach den Materialien nicht anspruchsberechtigt). -/
  krisenpflege : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 6: Dauerpflege, „zumindest mehr als 182 Tage“ und auf Dauer angelegt; Krisenpflege nach den
    Materialien nicht. -/
def dauerpflege (p : Pflege) : Wertung :=
  if p.krisenpflege || decide (p.geplanteTage ≤ 182) then .nein else p.aufDauer

/-- § 2 Abs 1 und 5: Gilt die Person als Vater? Beim Pflegevater kommt es auf die Dauerpflege an (§ 2 Abs 6).
    Bei der gleichgeschlechtlichen Adoptivmutter bleibt es offen (Spannung), bei der gleichgeschlechtlichen
    Pflegemutter offen nur, soweit die Pflege eine Dauerpflege sein kann. -/
def giltAlsVater (r : Rolle) (p : Pflege) : Wertung :=
  match r with
  | .leiblicherVater => .ja
  | .adoptivvater => .ja
  | .pflegevater => dauerpflege p
  | .frauElternteil144 => .ja
  | .anderePersonElternteil144 => .offen
  | .adoptivmutter true => .offen
  | .adoptivmutter false => .nein
  | .pflegemutter true => Wertung.und .offen (dauerpflege p)
  | .pflegemutter false => .nein
  | .geburtsmutter => .nein

/-- § 2 Abs 6: 182 Tage reichen nicht, 183 schon. -/
theorem dauerpflege_grenze :
    dauerpflege ⟨182, .ja, false⟩ = .nein ∧ dauerpflege ⟨183, .ja, false⟩ = .ja := by decide

/-- § 2 Abs 6: Eine Pflege bis 182 Tage ist nie Dauerpflege, auch wenn sie als dauerhaft gewollt ist. -/
theorem dauerpflege_kurz (p : Pflege) (h : p.geplanteTage ≤ 182) : dauerpflege p = .nein := by
  simp [dauerpflege, h]

/-- § 2 Abs 6 mit Materialien: Krisenpflege ist keine Dauerpflege, so lange sie auch dauern mag. -/
theorem krisenpflege_nie (p : Pflege) (h : p.krisenpflege = true) : dauerpflege p = .nein := by
  simp [dauerpflege, h]

/-- Die Fälle der Rollen: Die Frau nach § 144 ABGB gilt als Vater, die Geburtsmutter nicht; die übrigen
    hängen von Spannung, Wertung oder Wortlautfrage ab. -/
theorem rollen_ausgaenge :
    giltAlsVater .frauElternteil144 ⟨0, .offen, false⟩ = .ja ∧
    giltAlsVater .geburtsmutter ⟨400, .ja, false⟩ = .nein ∧
    giltAlsVater .anderePersonElternteil144 ⟨0, .offen, false⟩ = .offen ∧
    giltAlsVater (.adoptivmutter true) ⟨0, .offen, false⟩ = .offen ∧
    giltAlsVater (.adoptivmutter false) ⟨400, .ja, false⟩ = .nein ∧
    giltAlsVater (.pflegemutter true) ⟨400, .ja, false⟩ = .offen ∧
    giltAlsVater (.pflegemutter true) ⟨100, .ja, false⟩ = .nein ∧
    giltAlsVater (.pflegemutter true) ⟨400, .ja, true⟩ = .nein ∧
    giltAlsVater (.pflegemutter false) ⟨400, .ja, false⟩ = .nein ∧
    giltAlsVater .pflegevater ⟨400, .offen, false⟩ = .offen ∧
    giltAlsVater .pflegevater ⟨100, .ja, false⟩ = .nein := by decide

/-! ## § 3 Abs 2 und 3: Beginn bei Adoptiv- und Pflegekindern -/

/-- § 3 Abs 3 Satz 1: Der Bezug darf am Tag `beginn` (Tage nach der Geburt) anfangen, wenn das Kind nicht erst
    später in Pflege genommen wird; `uebernahme` ist der Tag der Übernahme (`none`: leibliches Kind, Beginn ab
    der Geburt). -/
def beginnZulaessig (uebernahme : Option Nat) (beginn : Nat) : Bool :=
  match uebernahme with
  | none => true
  | some u => u ≤ beginn

/-- § 3 Abs 2 und 3: Ein Bezug ab Tag `beginn` über `dauer` Tage liegt nicht vor der Übernahme, hat eine zulässige Dauer und liegt in
    den 91 Tagen. -/
def beginnMoeglich (uebernahme : Option Nat) (beginn dauer : Nat) : Bool :=
  beginnZulaessig uebernahme beginn && dauerZulaessig dauer && imRahmen beginn dauer

/-- § 3 Abs 2 und 3 (Zählung Tage 0 bis 90): Wird das Kind erst nach Tag 63 in Pflege genommen, gibt es für
    keine Dauer und keinen Beginn einen Bezug. -/
theorem spaete_uebernahme_kein_bonus (u beginn dauer : Nat) (h : 63 < u) :
    beginnMoeglich (some u) beginn dauer = false := by
  apply Bool.eq_false_iff.mpr
  intro hc
  simp only [beginnMoeglich, beginnZulaessig, dauerZulaessig, imRahmen, Bool.and_eq_true,
    decide_eq_true_eq] at hc
  omega

/-- § 3 Abs 2 und 3: Die Grenze ist scharf. Bei Übernahme an Tag 63 gehen 28 Tage ab Tag 63, bei Übernahme an
    Tag 64 nichts mehr. -/
theorem uebernahme_grenze :
    beginnMoeglich (some 63) 63 28 = true ∧ beginnMoeglich (some 64) 64 28 = false := by decide

/-- § 3 Abs 2 und 3: Bis zur Übernahme an Tag 63 passt nach diesen Absätzen immer ein Bezug, nämlich 28 Tage ab der
    Übernahme. -/
theorem fruehe_uebernahme_bonus (u : Nat) (h : u ≤ 63) : beginnMoeglich (some u) u 28 = true := by
  have h1 : u + 28 ≤ 91 := by omega
  simp [beginnMoeglich, beginnZulaessig, dauerZulaessig, imRahmen, h1]

/-- § 3 Abs 3: Vor der Übernahme in Pflege gebührt nichts. -/
theorem nicht_vor_uebernahme (u beginn dauer : Nat) (h : beginn < u) :
    beginnMoeglich (some u) beginn dauer = false := by
  have : beginnZulaessig (some u) beginn = false := by simp [beginnZulaessig]; omega
  simp [beginnMoeglich, this]

/-- § 3 Abs 3: Beim leiblichen Kind ist allein der Rahmen maßgeblich (ausgewiesen). -/
theorem leibliches_kind (beginn dauer : Nat) :
    beginnMoeglich none beginn dauer = (dauerZulaessig dauer && imRahmen beginn dauer) := by
  simp [beginnMoeglich, beginnZulaessig]

/-! ## Zusammenfügen mit `FamZeitbG.Anspruch` -/

/-- § 12 Abs 1: „auf Geburten nach dem 28. Februar 2017 anzuwenden“. -/
def anwendbar (geburt : Datum) : Bool := Datum.lt ⟨2017, 2, 28⟩ geburt

/-- Kommt das Kind nach der Rolle notwendig von anderswo (Adoptiv- oder Pflegekind)? -/
def Rolle.angenommen : Rolle → Bool
  | .adoptivvater | .pflegevater | .adoptivmutter _ | .pflegemutter _ => true
  | _ => false

/-- § 3 Abs 3 Satz 1 nach der Rolle: Bei Adoptiv- und Pflegeeltern ohne bekannten Tag der Übernahme ist der
    früheste Beginn offen. Bei den anderen Rollen kann ein Tag der Übernahme angegeben werden. -/
def beginnWert (r : Rolle) (uebernahme : Option Nat) (beginn : Nat) : Wertung :=
  if r.angenommen && uebernahme.isNone then .offen
  else Wertung.ofBool (beginnZulaessig uebernahme beginn)

/-- Die Voraussetzungen, die `FamZeitbG.Anspruch.pruefen` nicht kennt: wer als Vater gilt (§ 2 Abs 1, 5, 6) und
    der früheste Beginn (§ 3 Abs 3 Satz 1); `stichtag` ist der Tag der Geburt. `none`: Geburt vor dem Geltungsbeginn. Ein Beginn vor der Übernahme
    ist auch bei offener Vatereigenschaft ein Nein. -/
def zugang (stichtag : Datum) (r : Rolle) (p : Pflege) (uebernahme : Option Nat) (beginn : Nat) :
    Option Wertung :=
  if anwendbar stichtag then
    some (Wertung.und (giltAlsVater r p) (beginnWert r uebernahme beginn))
  else none

/-- § 12 Abs 1: Die Grenze ist der 28. Februar 2017. -/
theorem anwendbar_grenze_famzeit :
    anwendbar ⟨2017, 2, 28⟩ = false ∧ anwendbar ⟨2017, 3, 1⟩ = true := by decide

/-- Feststehend schlägt offen: Liegt der Beginn vor der Übernahme, ist der Zugang `nein`, welche Rolle auch
    immer offen ist. -/
theorem vor_uebernahme_nein (geburt : Datum) (r : Rolle) (p : Pflege) (u beginn : Nat)
    (hg : anwendbar geburt = true) (h : beginn < u) :
    zugang geburt r p (some u) beginn = some .nein := by
  have hb : beginnZulaessig (some u) beginn = false := by simp [beginnZulaessig]; omega
  have hn : ∀ w : Wertung, Wertung.und w .nein = .nein := by intro w; cases w <;> rfl
  simp [zugang, beginnWert, hg, hb, Wertung.ofBool, hn]

/-- Beispiele: die Adoption eines Neugeborenen mit Übernahme am Tag 10, ein Bezug ab Tag 10. -/
theorem zugang_beispiele_famzeit :
    zugang ⟨2026, 5, 4⟩ .adoptivvater ⟨0, .offen, false⟩ (some 10) 10 = some .ja ∧
    zugang ⟨2026, 5, 4⟩ .adoptivvater ⟨0, .offen, false⟩ (some 10) 9 = some .nein ∧
    zugang ⟨2026, 5, 4⟩ .adoptivvater ⟨0, .offen, false⟩ none 0 = some .offen ∧
    zugang ⟨2016, 5, 4⟩ .leiblicherVater ⟨0, .offen, false⟩ none 0 = none ∧
    zugang ⟨2026, 5, 4⟩ .anderePersonElternteil144 ⟨0, .offen, false⟩ none 0 = some .offen := by decide

/-! ## § 2 Abs 5 Satz 2: Vorrang in Zweifelsfällen -/

/-- Ein Elternteil, der den Bonus für dieselbe Geburt will. -/
structure Anwaerter where
  /-- Tag des Antrags (Tage nach der Geburt), `none`, wenn keiner gestellt ist. -/
  antrag : Option Nat
  /-- Betreut das Kind im Anspruchszeitraum überwiegend (Wertung). -/
  betreutUeberwiegend : Wertung
  deriving DecidableEq, Repr

/-- Wer Vorrang hat. -/
inductive Vorrecht where
  | erster | zweiter
  /-- Weder Antragstag noch Betreuung entscheiden. -/
  | offen
  /-- Kein Antrag gestellt. -/
  | keinAntrag
  deriving DecidableEq, Repr

/-- Vorrang nach der Betreuung: Wer nicht überwiegend betreut, wenn der andere es tut. -/
def nachBetreuung (a b : Wertung) : Vorrecht :=
  match a, b with
  | .nein, .ja => .erster
  | .ja, .nein => .zweiter
  | _, _ => .offen

/-- § 2 Abs 5 Satz 2: Der frühere Antrag entscheidet; bei gleichem Tag die Betreuung. Hat nur eine Person
    beantragt, hat sie den Antrag zuerst gestellt. -/
def vorrecht (a b : Anwaerter) : Vorrecht :=
  match a.antrag, b.antrag with
  | some x, some y =>
    if x < y then .erster else if y < x then .zweiter
    else nachBetreuung a.betreutUeberwiegend b.betreutUeberwiegend
  | some _, none => .erster
  | none, some _ => .zweiter
  | none, none => .keinAntrag

/-- Vertauscht man die Personen, vertauscht sich der Vorrang. -/
def Vorrecht.gespiegelt : Vorrecht → Vorrecht
  | .erster => .zweiter
  | .zweiter => .erster
  | v => v

/-- § 2 Abs 5 Satz 2: Die Regel behandelt beide gleich. -/
theorem vorrecht_symmetrisch (a b : Anwaerter) : vorrecht b a = (vorrecht a b).gespiegelt := by
  have hn : ∀ x y : Wertung, nachBetreuung y x = (nachBetreuung x y).gespiegelt := by
    intro x y; cases x <;> cases y <;> rfl
  rcases a with ⟨aa, ab⟩
  rcases b with ⟨ba, bb⟩
  cases aa with
  | none => cases ba <;> rfl
  | some x =>
    cases ba with
    | none => rfl
    | some y =>
      simp only [vorrecht]
      by_cases h1 : x < y
      · have h2 : ¬ y < x := by omega
        simp [h1, h2, Vorrecht.gespiegelt]
      · by_cases h2 : y < x
        · simp [h1, h2, Vorrecht.gespiegelt]
        · simp only [h1, h2, ite_false]
          exact hn _ _

/-- § 2 Abs 5 Satz 2: Wer früher beantragt, hat den Vorrang, wie auch immer betreut wird. -/
theorem vorrecht_frueherer_antrag (x y : Nat) (h : x < y) (u v : Wertung) :
    vorrecht ⟨some x, u⟩ ⟨some y, v⟩ = .erster := by
  simp [vorrecht, h]

/-- § 2 Abs 5 Satz 2: Bei gleichem Tag entscheidet, wer nicht überwiegend betreut; betreuen beide oder keine
    Person überwiegend, bleibt es offen. -/
theorem vorrecht_gleicher_tag :
    vorrecht ⟨some 5, .nein⟩ ⟨some 5, .ja⟩ = .erster ∧
    vorrecht ⟨some 5, .ja⟩ ⟨some 5, .nein⟩ = .zweiter ∧
    vorrecht ⟨some 5, .nein⟩ ⟨some 5, .nein⟩ = .offen ∧
    vorrecht ⟨some 5, .ja⟩ ⟨some 5, .ja⟩ = .offen ∧
    vorrecht ⟨none, .ja⟩ ⟨some 90, .nein⟩ = .zweiter ∧
    vorrecht ⟨none, .ja⟩ ⟨none, .nein⟩ = .keinAntrag := by decide

/-! ## § 2 Abs 1 Z 5 mit Abs 7: die 182 Tage vor Bezugsbeginn -/

/-- Was an einem der 182 Tage vorliegt. -/
inductive Tagesstatus where
  /-- Kranken- und pensionsversicherungspflichtige Erwerbstätigkeit tatsächlich ausgeübt. -/
  | erwerbstaetig
  /-- Karenz nach dem VKG: Geburtstag des Kindes, für das sie genommen wird, und die Länge der Erwerbstätigkeit
      davor in Kalendertagen. Vorausgesetzt ist, dass die Karenz die Erwerbstätigkeit nur vorübergehend unterbricht. -/
  | karenzVKG (kind : Datum) (vorherTage : Nat)
  /-- Präsenzdienst (OGH 10 ObS 38/19i: nicht gleichgestellt). -/
  | praesenzdienst
  /-- Sonst ohne Erwerbstätigkeit. § 2 Abs 1 Z 5 verlangt eine „tatsächlich ausgeübte“ Erwerbstätigkeit und sagt nicht, ob
      Urlaub oder Krankenstand in einem aufrechten Dienstverhältnis dazu zählen. Das Modell prüft das nicht: Die Einordnung
      jedes Tages trifft, wer die Liste bildet. (Die Ausnahme des § 2 Abs 4 für die Entgeltfortzahlung betrifft nur die
      Familienzeit selbst.) -/
  | ohne
  deriving Repr, DecidableEq

/-- Zählt der Tag `d` als Erwerbstätigkeit (§ 2 Abs 1 Z 5 mit Abs 7)? Am zweiten Geburtstag selbst offen. -/
def zaehlt (d : Datum) : Tagesstatus → Wertung
  | .erwerbstaetig => .ja
  | .karenzVKG kind vorher =>
    if vorher < 182 || Datum.lt d kind then .nein
    else if Datum.lt d (Datum.geburtstag kind 2) then .ja
    else if d = Datum.geburtstag kind 2 then .offen
    else .nein
  | .praesenzdienst => .nein
  | .ohne => .nein

/-- § 2 Abs 7: Vor dem zweiten Geburtstag gleichgestellt, an ihm offen, danach nicht. -/
theorem karenz_bis_zweiter_geburtstag :
    zaehlt ⟨2026, 3, 9⟩ (.karenzVKG ⟨2024, 3, 10⟩ 182) = .ja ∧
    zaehlt ⟨2026, 3, 10⟩ (.karenzVKG ⟨2024, 3, 10⟩ 182) = .offen ∧
    zaehlt ⟨2026, 3, 11⟩ (.karenzVKG ⟨2024, 3, 10⟩ 182) = .nein ∧
    zaehlt ⟨2026, 3, 9⟩ (.karenzVKG ⟨2024, 3, 10⟩ 181) = .nein := by decide

/-- Eine Karenz für ein Kind gibt es nicht vor dessen Geburt. -/
theorem karenz_nicht_vor_geburt :
    zaehlt ⟨2024, 3, 9⟩ (.karenzVKG ⟨2024, 3, 10⟩ 182) = .nein ∧
    zaehlt ⟨2024, 3, 10⟩ (.karenzVKG ⟨2024, 3, 10⟩ 182) = .ja := by decide

/-- § 2 Abs 7: „zuvor mindestens 182 Kalendertage“: Mit weniger zählt kein Tag der Karenz. -/
theorem karenz_zu_kurz_beschaeftigt (d kind : Datum) (v : Nat) (h : v < 182) :
    zaehlt d (.karenzVKG kind v) = .nein := by
  simp [zaehlt, h]

/-- § 12 Abs 1 stellt auf die Geburt ab: Der Bezug eines erfassten Kindes beginnt nicht vor dessen Geburt. -/
def erfasst (stichtag bezugsbeginn : Datum) : Bool := anwendbar stichtag && Datum.le stichtag bezugsbeginn

/-- Der erste Tag des Zeitraums: 182 Tage vor dem Bezugsbeginn (ErläutRV 1110: der Tag davor ist der erste Tag
    der Rückrechnung). `stichtag` ist der Tag der Geburt; `none` vor dem Geltungsbeginn oder bei einem Beginn
    vor der Geburt. -/
def fensterAnfang (stichtag bezugsbeginn : Datum) : Option Datum :=
  if erfasst stichtag bezugsbeginn then some (Datum.ofTag (Datum.toTag bezugsbeginn - 182)) else none

/-- Beispiel der Materialien, Bezug ab 5. 1. 2018: 182 Tage davor beginnen am 7. 7. 2017; der in den Materialien
    genannte 6. 7. 2017 wäre der 183. Tag. -/
theorem fenster_beispiel_materialien :
    fensterAnfang ⟨2017, 12, 1⟩ ⟨2018, 1, 5⟩ = some ⟨2017, 7, 7⟩ ∧
    Datum.toTag ⟨2018, 1, 5⟩ - Datum.toTag ⟨2017, 7, 6⟩ = 183 := by decide +kernel

/-- Die Zählung der Tage ab dem Tag `t` (Tageszahl), jeweils als `Wertung`. -/
def tageswerte (t : Nat) : List Tagesstatus → List Wertung
  | [] => []
  | s :: ss => zaehlt (Datum.ofTag t) s :: tageswerte (t + 1) ss

/-- Die `Vorbeschaeftigung`, wenn jeder offene Tag als `offenAls` gezählt wird. -/
def alsVorbeschaeftigung (offenAls : Bool) (ws : List Wertung) (alv : AlvLeistung) : Vorbeschaeftigung :=
  let gezaehlt := ws.map fun w => match w with | .ja => true | .nein => false | .offen => offenAls
  ⟨gezaehlt.count false, gezaehlt.head? != some true, alv⟩

/-- Beide Entscheidungen der offenen Tage: stimmen sie überein, gilt das Ergebnis, sonst `offen`. -/
def ausTageswerten (ws : List Wertung) (alv : AlvLeistung) : Wertung :=
  let streng := (alsVorbeschaeftigung false ws alv).erfuellt
  let mild := (alsVorbeschaeftigung true ws alv).erfuellt
  if streng = mild then streng else .offen

/-- § 2 Abs 1 Z 5 mit Abs 7: Erwerbstätigkeit in den 182 Tagen vor dem Bezugsbeginn, mit den gleichgestellten
    Tagen; `stichtag` ist der Tag der Geburt. `none`: Die Liste hat nicht genau 182 Tage (Eingabefehler), die
    Geburt liegt vor dem Geltungsbeginn (§ 12 Abs 1) oder der Bezug vor der Geburt. -/
def erwerbErfordernis (stichtag bezugsbeginn : Datum) (tage : List Tagesstatus) (alv : AlvLeistung) : Option Wertung :=
  if tage.length = 182 && erfasst stichtag bezugsbeginn then some (ausTageswerten (tageswerte (Datum.toTag bezugsbeginn - 182) tage) alv)
  else none

/-- 182 Tage Erwerbstätigkeit ohne Leistung erfüllen das Erfordernis. -/
theorem durchgehend_erwerbstaetig :
    ausTageswerten (List.replicate 182 .ja) .keine = .ja := by decide +kernel

/-- § 2 Abs 1 Z 5: 14 Tage ohne Erwerb am Ende schaden nicht, 15 schon. -/
theorem luecke_am_ende :
    ausTageswerten (List.replicate 168 .ja ++ List.replicate 14 .nein) .keine = .ja ∧
    ausTageswerten (List.replicate 167 .ja ++ List.replicate 15 .nein) .keine = .nein := by decide +kernel

/-- Ein offener Tag entscheidet nur an der Grenze: Bei 14 sicheren Lückentagen und einem offenen bleibt es
    offen, bei 13 sicheren nicht. -/
theorem offener_tag_an_der_grenze :
    ausTageswerten (List.replicate 167 .ja ++ .offen :: List.replicate 14 .nein) .keine = .offen ∧
    ausTageswerten (List.replicate 168 .ja ++ .offen :: List.replicate 13 .nein) .keine = .ja := by
  decide +kernel

/-- § 2 Abs 7: Liegen alle 182 Tage in einer Karenz vor dem zweiten Geburtstag des Kindes, nach mindestens
    182 Tagen Erwerbstätigkeit, ist das Erfordernis erfüllt. -/
theorem karenz_im_fenster :
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 182 (.karenzVKG ⟨2025, 3, 1⟩ 182)) .keine = some .ja ∧
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 182 (.karenzVKG ⟨2025, 3, 1⟩ 181)) .keine = some .nein := by
  decide +kernel

/-- § 2 Abs 7: Läuft die Karenz über den zweiten Geburtstag hinaus (hier am 3. Mai 2026 und damit am letzten Tag
    des Zeitraums), ist nur dieser Tag offen, und ein offener Tag allein schadet nicht. -/
theorem karenz_ueber_den_geburtstag :
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 182 (.karenzVKG ⟨2024, 5, 3⟩ 182)) .keine = some .ja ∧
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 182 (.karenzVKG ⟨2024, 4, 19⟩ 182)) .keine = some .offen ∧
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 182 (.karenzVKG ⟨2024, 4, 18⟩ 182)) .keine = some .nein := by
  decide +kernel

/-- Präsenzdienst am Anfang des Zeitraums: Der Zeitraum beginnt ohne Erwerbstätigkeit. Zum Zivildienst sagt das
    Modell nichts. -/
theorem praesenzdienst_zaehlt_nicht :
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 30 .praesenzdienst ++ List.replicate 152 .erwerbstaetig) .keine
      = some .nein ∧
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 181 .erwerbstaetig) .keine = none ∧
    erwerbErfordernis ⟨2017, 2, 28⟩ ⟨2017, 3, 5⟩ (List.replicate 182 .erwerbstaetig) .keine = none ∧
    erwerbErfordernis ⟨2017, 3, 1⟩ ⟨2017, 3, 5⟩ (List.replicate 182 .erwerbstaetig) .keine = some .ja := by
  decide +kernel

end AustrianLawLean.FamZeitbG.Personenkreis
