import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Hausbesorgergesetz: Befristung, Entlassung und Austritt (§§ 18 Abs 1, 19 bis 21 HbG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970 (Gesetzesnummer
`10008251`): § 18 (`NOR12096156`), § 19 (`NOR12096157`), § 20 (`NOR12096158`), § 21 (`NOR12096159`).

Zitate:
* **§ 18 Abs 1 HbG:** „Die Befristung eines Dienstverhältnisses kann rechtswirksam nur schriftlich vereinbart werden. Ein
  befristetes Dienstverhältnis endet mit dem Ablauf der Zeit, für die es eingegangen worden ist.“
* **§ 19 Abs 1 HbG:** „Das Dienstverhältnis kann, wenn es für bestimmte Zeit eingegangen wurde, vor Ablauf dieser Zeit, sonst
  aber ohne Einhaltung einer Kündigungsfrist von jedem Teile aus wichtigen Gründen gelöst werden.“
* **§ 20 HbG:** „Als ein wichtiger Grund (§ 19), der den Hauseigentümer zur Entlassung berechtigt, ist es insbesondere
  anzusehen: 1. wenn der Hausbesorger eine gerichtlich strafbare Handlung, die nur vorsätzlich begangen werden kann und mit mehr
  als einjähriger Freiheitsstrafe bedroht ist, oder sonst eine von Amts wegen zu verfolgende strafbare Handlung aus Gewinnsucht
  oder gegen die öffentliche Sittlichkeit begeht; 2. wenn der Hausbesorger sich einer strafbaren Handlung gegen das Eigentum, die
  Sittlichkeit oder die körperliche Sicherheit gegen den Hauseigentümer, dessen Stellvertreter oder einen Hausbewohner schuldig
  macht, sofern es sich nicht um Fälle handelt, die nach den Umständen als geringfügig zu bezeichnen sind; dem Verhalten des
  Hausbesorgers steht, insoweit er es unterließ, nach Aufforderung durch den Hauseigentümer die ihm mögliche Abhilfe zu schaffen,
  das Verhalten der in der Wohnung des Hausbesorgers wohnenden Personen gleich; 3. wenn der Hausbesorger sich einer strafbaren
  Handlung gegen die Sicherheit der Ehre des Hauseigentümers, dessen Stellvertreters oder deren Angehöriger schuldig macht, sofern
  es sich nicht um Fälle handelt, die nach den Umständen als geringfügig zu bezeichnen sind; 4. wenn der Hausbesorger wesentliche
  Vertragspflichten gröblich und trotz vorheriger schriftlicher Verwarnung durch den Hauseigentümer beharrlich vernachlässigt;
  5. wenn der Hausbesorger seine Stellung zur Vereitlung der im öffentlichen Interesse getroffenen Wohnungsfürsorgemaßnahmen aus
  Gewinnsucht mißbraucht.“
* **§ 21 HbG:** „Als ein wichtiger Grund (§ 19), der den Hausbesorger zum Austritt berechtigt, ist es insbesondere anzusehen:
  1. wenn sich der Hauseigentümer strafbarer Handlungen gegen die Sicherheit der Ehre, die körperliche Sicherheit oder
  Verletzungen der Sittlichkeit gegen den Hausbesorger oder dessen Angehörige zuschulden kommen läßt oder es verweigert, den
  Hausbesorger gegen solche Handlungen des Stellvertreters oder eines Angehörigen des Hauseigentümers oder eines Hausbewohners zu
  schützen, sofern es sich nicht um Fälle handelt, die nach den Umständen als geringfügig anzusehen sind; 2. wenn der
  Hauseigentümer das dem Hausbesorger zukommende Entgelt ungebührlich verkürzt oder vorenthält, insbesondere wenn er fällige
  Forderungen trotz Aufforderung nicht spätestens acht Tage nach der Aufforderung bezahlt, dem Hausbesorger die eingeräumte
  Wohnung schmälert oder andere wesentliche Vertragsbestimmungen verletzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Webseite, Justiz): Norm „HbG §20“ (zehn Rechtssätze), „HbG §21“ (keine Treffer).

* **OGH RS0063184** (ECLI:AT:OGH0002:1990:RS0063184): »Bei Fehlen eines Elementes der demonstrativ aufgezählten
  Entlassungstatbestände kann nur dann ein den ausdrücklich genannten Gründen gleichzuhaltender Tatbestand angenommen werden, wenn
  anstelle dieses fehlenden Tatbestandselementes ein anderes mindestens ebenso schwerwiegendes […]« Ein unbenannter Grund ist also
  möglich, aber nicht bei jeder Abweichung: Das Modell gibt dort `offen` und entscheidet die Schwere nicht.
* **OGH RS0063230** (ECLI:AT:OGH0002:1982:RS0063230): »Für die nach § 20 Z 4 HbG notwendige schriftliche "Verwarnung" ist weder ein
  bestimmter Wortlaut noch die Androhung rechtlicher Konsequenzen erforderlich […]«. Die Eingabe `schriftlichVerwarnt` braucht
  keine Form darüber hinaus.
* **OGH RS0062902** (ECLI:AT:OGH0002:1972:RS0062902): »Im Verfahren über eine Kündigung oder Entlassung wegen gröblicher
  Vernachlässigung der Reinigungspflicht kommt es nicht darauf an, ob sich der Hausbesorger an die in § 4 Abs 1 Z 1 lit a HbG
  angeführten zeitlichen Mindestabstände gehalten hat […]«. Die Takte aus `HbG.Pflichten` sind daher **kein** Maßstab für Z 4;
  `z4` nimmt die gröbliche Vernachlässigung als Wertung entgegen.
* **OGH RS0063214** (ECLI:AT:OGH0002:1988:RS0063214): »[…] nur dessen Verhalten, den Hausbesorger allenfalls im Sinne des § 20 Z 2
  HbG haftbar machen.« (zum Zuzug eines Ehegatten oder Lebensgefährten) Passt zu `z2`: nicht das Wohnen, sondern das Verhalten
  zählt.

## Befunde

* **Nie ein Nein** (`entlassung_nie_nein`, `austritt_nie_nein`): §§ 20 und 21 zählen mit „insbesondere“ Beispiele auf. Trifft keiner
  der benannten Tatbestände zu, kann ein anderer wichtiger Grund bestehen: Das Ergebnis ist dann `offen`, nie `nein`.
* **Ein Jahr Strafdrohung reicht in Z 1 erster Fall nicht** (`entlassung_strafdrohung_grenze`): „mit mehr als einjähriger Freiheitsstrafe
  bedroht“. Die zweite Fallgruppe (von Amts wegen zu verfolgen, aus Gewinnsucht oder gegen die öffentliche Sittlichkeit) kennt keine
  Mindeststrafe.
* **Ehrverletzung gegen Bewohner nennt Z 3 nicht** (`ehre_gegen_bewohner_nicht_benannt`): Z 2 schützt Hauseigentümer, Stellvertreter
  und Hausbewohner, Z 3 nur Hauseigentümer, Stellvertreter und deren Angehörige.
* **Mitbewohner in Z 2** (`mitbewohner_nur_nach_aufforderung`): Ihr Verhalten zählt dort nur, soweit die mögliche Abhilfe nach
  Aufforderung unterblieb. Die anderen Ziffern modelliert das Modell nur für Handlungen des Hausbesorgers selbst.
* **Acht Tage** (`hbg_zahlungsverzug_beispiele`): Zahlung am achten Tag nach der Aufforderung ist rechtzeitig; endet die Frist an einem freien
  Tag, verschiebt sich ihr Ende (Art 5 EuFrÜb, **Lesart** zur Regel des § 903 ABGB, siehe `Grundlagen.Fristende`).

## Geltungsbeginn

Nur Dienstverhältnisse, die vor dem 1. Juli 2000 abgeschlossen wurden (§ 31 Abs 5, `HbG.Geltung`). Die §§ 18 bis 21 gelten in der
einzigen Fassung des RIS (seit 1. Juli 1970; § 20 idF BGBl. Nr. 422/1974 seit 1. Jänner 1975, der Wortlaut davor liegt dort
nicht vor). `entlassungsgrundAm` gibt für frühere Tage `none`; die übrigen Funktionen führen keinen Stichtag.

## Nicht modelliert

* Ob eine Handlung strafbar ist, mit welcher Höchststrafe, ob sie von Amts wegen zu verfolgen ist: Eingaben (Strafrecht).
* Weitere wichtige Gründe („insbesondere“), die Verwirkung bei verspäteter Entlassung oder verspätetem Austritt (etwa ein Austritt, nachdem der Rückstand schon
  bezahlt ist) und die Rechtsfolge einer unberechtigten
  Entlassung oder eines unberechtigten Austritts (das Gesetz nennt sie nicht).
* Die Befristung ohne Schriftform: Das Gesetz sagt nur, dass sie nicht rechtswirksam vereinbart werden kann; dass das
  Dienstverhältnis dann unbefristet ist, ist die naheliegende Folge (**Lesart**).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 Abs 1, 19 bis 21 HbG | `entlassung_nie_nein`, `ehre_gegen_bewohner_nicht_benannt`, `mitbewohner_nur_nach_aufforderung`, `entlassung_strafdrohung_grenze`

namespace AustrianLawLean.HbG.Entlassung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende)

/-! ## Befristung (§ 18 Abs 1) -/

/-- § 18 Abs 1: Ende eines befristeten Dienstverhältnisses: das vereinbarte Ende, wenn die Befristung schriftlich vereinbart ist;
    sonst `none` (die Befristung ist nicht rechtswirksam, **Lesart**: unbefristet). -/
def befristungsEnde (schriftlich : Bool) (ende : Datum) : Option Datum := if schriftlich then some ende else none

/-- **Beispiel:** Schriftlich endet es am vereinbarten Tag, mündlich nicht. -/
theorem hbg_befristung_beispiele :
    befristungsEnde true ⟨2026, 12, 31⟩ = some ⟨2026, 12, 31⟩ ∧ befristungsEnde false ⟨2026, 12, 31⟩ = none := by decide

/-! ## Entlassungsgründe (§ 20) -/

/-- Gegen wen sich eine Handlung richtet. -/
inductive Opfer where
  | hauseigentuemer
  | stellvertreter
  /-- Angehöriger des Hauseigentümers oder seines Stellvertreters. -/
  | angehoerigerDerHausseite
  | hausbewohner
  | sonst
  deriving DecidableEq, Repr

/-- Eine strafbare Handlung nach Z 1. -/
structure Straftat where
  gerichtlichStrafbar : Bool
  nurVorsaetzlichBegehbar : Bool
  /-- Angedrohte Höchststrafe in Monaten. -/
  hoechststrafeMonate : Nat
  vonAmtsWegenZuVerfolgen : Bool
  ausGewinnsucht : Wertung := .offen
  gegenOeffentlicheSittlichkeit : Wertung := .offen

/-- Worauf sich eine Handlung nach Z 2 richtet. -/
inductive Rechtsgut where
  | eigentum
  | sittlichkeit
  | koerperlicheSicherheit
  | sonstiges
  deriving DecidableEq, Repr

/-- Wer handelt. -/
inductive Taeter where
  | hausbesorger
  /-- Eine in der Wohnung des Hausbesorgers wohnende Person; `aufgefordert`: der Hauseigentümer hat ihn aufgefordert, Abhilfe zu
      schaffen; `abhilfeMoeglichUnterlassen`: er unterließ die ihm mögliche Abhilfe. -/
  | mitbewohner (aufgefordert abhilfeMoeglichUnterlassen : Bool)
  deriving DecidableEq, Repr

/-- Ein Vorfall nach § 20 Z 1 bis 5. `straftat`, `ehre`, `pflicht` und `wohnungsfuersorge` führen keinen Täter: Sie meinen
    eine Handlung des Hausbesorgers selbst. -/
inductive Vorfall where
  | straftat (s : Straftat)
  | angriff (t : Taeter) (g : Rechtsgut) (o : Opfer) (strafbar geringfuegig : Wertung)
  | ehre (o : Opfer) (strafbar geringfuegig : Wertung)
  | pflicht (wesentlich : Wertung) (groeblich : Wertung) (schriftlichVerwarnt : Bool) (beharrlich : Wertung)
  | wohnungsfuersorge (vereitelt : Bool) (ausGewinnsucht : Wertung)

/-- Z 1: gerichtlich strafbar, nur vorsätzlich, mehr als ein Jahr; oder von Amts wegen zu verfolgen und aus Gewinnsucht oder gegen
    die öffentliche Sittlichkeit. -/
def z1 (s : Straftat) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (s.gerichtlichStrafbar && s.nurVorsaetzlichBegehbar && decide (12 < s.hoechststrafeMonate)))
    (Wertung.und (Wertung.ofBool s.vonAmtsWegenZuVerfolgen)
      (Wertung.oder s.ausGewinnsucht s.gegenOeffentlicheSittlichkeit))

/-- Z 2: strafbare Handlung gegen Eigentum, Sittlichkeit oder körperliche Sicherheit gegen Hauseigentümer, Stellvertreter oder Hausbewohner,
    nicht geringfügig; das Verhalten der Mitbewohner zählt nur nach unterlassener Abhilfe auf Aufforderung. -/
def z2 (t : Taeter) (g : Rechtsgut) (o : Opfer) (strafbar geringfuegig : Wertung) : Wertung :=
  Wertung.ofBool
      ((match t with
        | .hausbesorger => true
        | .mitbewohner a u => a && u) &&
        decide (g ≠ .sonstiges) && decide (o = .hauseigentuemer ∨ o = .stellvertreter ∨ o = .hausbewohner))
    |>.und (Wertung.und strafbar geringfuegig.nicht)

/-- Z 3: strafbare Handlung gegen die Sicherheit der Ehre von Hauseigentümer, Stellvertreter oder deren Angehörige, nicht geringfügig. -/
def z3 (o : Opfer) (strafbar geringfuegig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (o = .hauseigentuemer ∨ o = .stellvertreter ∨ o = .angehoerigerDerHausseite)))
    (Wertung.und strafbar geringfuegig.nicht)

/-- Z 4: wesentliche Vertragspflichten gröblich und trotz schriftlicher Verwarnung beharrlich vernachlässigt. -/
def z4 (wesentlich : Wertung) (groeblich : Wertung) (schriftlichVerwarnt : Bool) (beharrlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool schriftlichVerwarnt) (Wertung.und wesentlich (Wertung.und groeblich beharrlich))

/-- Z 5: Stellung zur Vereitlung von Wohnungsfürsorgemaßnahmen aus Gewinnsucht missbraucht. -/
def z5 (vereitelt : Bool) (ausGewinnsucht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool vereitelt) ausGewinnsucht

/-- Erfüllt der Vorfall seinen benannten Tatbestand? -/
def benannt : Vorfall → Wertung
  | .straftat s => z1 s
  | .angriff t g o s k => z2 t g o s k
  | .ehre o s k => z3 o s k
  | .pflicht w g v b => z4 w g v b
  | .wohnungsfuersorge v g => z5 v g

/-- § 20: Berechtigt ein wichtiger Grund zur Entlassung? `ja`, wenn ein benannter Tatbestand feststeht; sonst `offen` (auch wenn
    keiner zutrifft, weil § 20 „insbesondere“ sagt). -/
def entlassungsgrund (vorfaelle : List Vorfall) : Wertung :=
  if vorfaelle.any (fun v => decide (benannt v = .ja)) then .ja else .offen

/-- § 20 zu einem Tag: die Fassung BGBl. Nr. 422/1974 gilt seit dem 1. Jänner 1975; die davor liegt im RIS nicht vor, für
    frühere Tage daher `none`. -/
def entlassungsgrundAm (stichtag : Datum) (vorfaelle : List Vorfall) : Option Wertung :=
  if Datum.lt stichtag ⟨1975, 1, 1⟩ then none else some (entlassungsgrund vorfaelle)

/-- **Beispiele (Grenztage):** Am 31. Dezember 1974 nicht beurteilt, am 1. Jänner 1975 schon. -/
theorem entlassung_stichtag :
    entlassungsgrundAm ⟨1974, 12, 31⟩ [.wohnungsfuersorge true .ja] = none ∧
    entlassungsgrundAm ⟨1975, 1, 1⟩ [.wohnungsfuersorge true .ja] = some .ja := by decide

/-- Ist unter den Vorfällen ein benannter Tatbestand noch offen (Wertung nicht entschieden)? Sonst ist keiner erfüllt. -/
def benannterOffen (vorfaelle : List Vorfall) : Bool :=
  !vorfaelle.any (fun v => decide (benannt v = .ja)) && vorfaelle.any (fun v => decide (benannt v = .offen))

/-- **Satz (nie ein Nein):** Das Modell verneint eine Entlassung nie. -/
theorem entlassung_nie_nein (vs : List Vorfall) : entlassungsgrund vs ≠ .nein := by
  unfold entlassungsgrund
  split <;> simp

example : entlassungsgrund [.ehre .hauseigentuemer .ja .nein] ≠ .nein := entlassung_nie_nein _

/-- **Satz (ein feststehender Grund genügt):** Steht für einen Vorfall der Tatbestand fest, ist die Antwort `ja`, was auch sonst
    offen ist. -/
theorem feststehender_grund (vs : List Vorfall) (v : Vorfall) (h : v ∈ vs) (hv : benannt v = .ja) :
    entlassungsgrund vs = .ja := by
  unfold entlassungsgrund
  rw [ite_eq_left]
  exact List.any_eq_true.mpr ⟨v, h, by simp [hv]⟩

example : entlassungsgrund [.ehre .hauseigentuemer .ja .nein] = .ja :=
  feststehender_grund _ (.ehre .hauseigentuemer .ja .nein) (by simp) (by decide)

/-- **Satz (Mehr Vorfälle schaden nie):** Ein weiterer Vorfall macht aus `ja` kein anderes Ergebnis. -/
theorem grund_monoton_liste (vs : List Vorfall) (v : Vorfall) (h : entlassungsgrund vs = .ja) :
    entlassungsgrund (v :: vs) = .ja := by
  unfold entlassungsgrund at *
  by_cases ha : (vs.any fun w => decide (benannt w = .ja)) = true
  · simp [List.any_cons, ha]
  · rw [ite_eq_right ha] at h
    cases h

example : entlassungsgrund [.wohnungsfuersorge false .nein, .ehre .hauseigentuemer .ja .nein] = .ja :=
  grund_monoton_liste [.ehre .hauseigentuemer .ja .nein] (.wohnungsfuersorge false .nein) (by decide)

/-- **Satz (Mitbewohner):** Das Verhalten einer Person in der Wohnung des Hausbesorgers zählt nach Z 2 nicht, wenn er nicht
    aufgefordert wurde oder keine ihm mögliche Abhilfe unterließ. -/
theorem mitbewohner_nur_nach_aufforderung (a u : Bool) (h : (a && u) = false) (g : Rechtsgut) (o : Opfer) (s k : Wertung) :
    z2 (.mitbewohner a u) g o s k = .nein := by
  cases a <;> cases u <;> simp at h <;> simp [z2, Wertung.ofBool, Wertung.und]

example : z2 (.mitbewohner true false) .eigentum .hauseigentuemer .ja .nein = .nein :=
  mitbewohner_nur_nach_aufforderung true false rfl .eigentum .hauseigentuemer .ja .nein

/-- **Satz (Ehre gegen Bewohner):** Z 3 nennt Hausbewohner nicht; die Ehrverletzung gegen sie ist kein benannter Grund, die
    Verletzung der körperlichen Sicherheit desselben Bewohners dagegen schon (Z 2). -/
theorem ehre_gegen_bewohner_nicht_benannt :
    benannt (.ehre .hausbewohner .ja .nein) = .nein ∧
    benannt (.angriff .hausbesorger .koerperlicheSicherheit .hausbewohner .ja .nein) = .ja ∧
    benannt (.ehre .angehoerigerDerHausseite .ja .nein) = .ja ∧
    benannt (.angriff .hausbesorger .koerperlicheSicherheit .angehoerigerDerHausseite .ja .nein) = .nein := by decide

/-- **Beispiele (Z 1, Grenze der Strafdrohung):** Höchstens ein Jahr genügt im ersten Fall nicht, 13 Monate schon; die
    Fallgruppe ‚von Amts wegen, aus Gewinnsucht‘ braucht keine Mindeststrafe; ohne Entscheidung über die Gewinnsucht offen. -/
theorem entlassung_strafdrohung_grenze :
    z1 ⟨true, true, 12, false, .nein, .nein⟩ = .nein ∧ z1 ⟨true, true, 13, false, .nein, .nein⟩ = .ja ∧
    z1 ⟨true, false, 60, false, .nein, .nein⟩ = .nein ∧ z1 ⟨true, false, 1, true, .ja, .nein⟩ = .ja ∧
    z1 ⟨true, false, 1, true, .offen, .nein⟩ = .offen ∧ z1 ⟨true, false, 1, true, .offen, .ja⟩ = .ja := by decide

/-- **Beispiele (Z 2, Z 4, Z 5):** Geringfügige oder nicht strafbare Sachbeschädigung nicht, erhebliche
    strafbare schon; Pflichtvernachlässigung nur mit
    schriftlicher Verwarnung; offene Beharrlichkeit bleibt offen; ohne Vorfall ist die Entlassung offen, nicht verneint. -/
theorem hbg_entlassung_beispiele :
    z2 .hausbesorger .eigentum .hauseigentuemer .ja .ja = .nein ∧
    z2 .hausbesorger .eigentum .hauseigentuemer .ja .nein = .ja ∧
    z2 .hausbesorger .eigentum .hauseigentuemer .nein .nein = .nein ∧
    z2 .hausbesorger .eigentum .hauseigentuemer .offen .nein = .offen ∧
    z3 .hauseigentuemer .nein .nein = .nein ∧
    z2 (.mitbewohner true true) .eigentum .hausbewohner .ja .nein = .ja ∧
    z4 .ja .ja false .ja = .nein ∧ z4 .ja .ja true .ja = .ja ∧ z4 .ja .ja true .offen = .offen ∧
    z4 .offen .ja true .ja = .offen ∧ z4 .offen .ja false .ja = .nein ∧ z4 .nein .offen true .ja = .nein ∧
    z5 true .ja = .ja ∧ z5 false .ja = .nein ∧ entlassungsgrund [] = .offen ∧
    entlassungsgrund [.ehre .hausbewohner .ja .nein, .pflicht .ja .ja true .ja] = .ja ∧
    benannterOffen [.pflicht .ja .ja true .offen] = true ∧ benannterOffen [.ehre .hausbewohner .ja .nein] = false := by decide

/-! ## Austrittsgründe (§ 21) -/

/-- Die geschützten Güter des § 21 Z 1. -/
inductive AustrittsGut where
  | ehre
  | koerperlicheSicherheit
  | sittlichkeit
  | sonstiges
  deriving DecidableEq, Repr

/-- Gegen wen die Handlung nach Z 1 geht. -/
inductive AustrittsOpfer where
  | hausbesorger
  | angehoerigerDesHausbesorgers
  | sonst
  deriving DecidableEq, Repr

/-- Wer die Handlung setzt. -/
inductive Handelnder where
  | hauseigentuemer
  | stellvertreter
  | angehoerigerDesEigentuemers
  | hausbewohner
  | sonst
  deriving DecidableEq, Repr

/-- § 21 Z 1: strafbare Handlung des Hauseigentümers, oder Handlung des Stellvertreters, eines Angehörigen oder Hausbewohners,
    gegen die der Hauseigentümer den Schutz verweigert. `schutzVerweigert` ist nur bei Handlungen Dritter von Belang. Bei Ehre
    und körperlicher Sicherheit muss die Handlung `strafbar` sein; ob ‚strafbarer Handlungen‘ auch die Verletzungen der
    Sittlichkeit erfasst, lässt der Satzbau offen: nicht strafbare Verletzung der Sittlichkeit ergibt `offen` (**Lesart**,
    `sittlichkeit_ohne_strafbarkeit_offen`). -/
def austrittZ1 (wer : Handelnder) (gut : AustrittsGut) (opfer : AustrittsOpfer) (schutzVerweigert : Bool)
    (strafbar geringfuegig : Wertung) : Wertung :=
  Wertung.und
    (Wertung.ofBool
      (decide (gut ≠ .sonstiges) && decide (opfer ≠ .sonst) &&
        (match wer with
          | .hauseigentuemer => true
          | .stellvertreter | .angehoerigerDesEigentuemers | .hausbewohner => schutzVerweigert
          | .sonst => false)))
    (Wertung.und (if gut = .sittlichkeit then Wertung.oder .offen strafbar else strafbar) geringfuegig.nicht)

/-- **Satz (Sittlichkeit und Strafbarkeit):** Ohne Strafbarkeit ist die Verletzung der körperlichen Sicherheit kein benannter
    Grund, bei der Sittlichkeit bleibt es offen. -/
theorem sittlichkeit_ohne_strafbarkeit_offen :
    austrittZ1 .hauseigentuemer .koerperlicheSicherheit .hausbesorger false .nein .nein = .nein ∧
    austrittZ1 .hauseigentuemer .sittlichkeit .hausbesorger false .nein .nein = .offen ∧
    austrittZ1 .hauseigentuemer .sittlichkeit .hausbesorger false .ja .nein = .ja := by decide

/-- Liegt der Tag im Zeitraum, für den die Tageszählung rechnet (ab 2000, `Datum.toTag`)? -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-- § 21 Z 2, Beispiel: Ende der Frist von acht Tagen nach der Aufforderung (Art 5 EuFrÜb, **Lesart**). -/
def zahlungsfrist (aufforderung : Datum) : Option Ende :=
  if !zaehlbar aufforderung then none
  else some (Regel.zivilrecht.ende argKalender (Datum.toTag aufforderung + 8))

/-- § 21 Z 2: Ist der Hauseigentümer mit einer fälligen, angeforderten Forderung im Verzug? `zahlung`: Tag der Zahlung,
    `none`: nicht bezahlt. Vor 2000 `offen` (Tageszählung). `ja`, wenn die Zahlung nach dem Ende der acht Tage liegt oder (unbezahlt) das Ende am Stichtag vorbei
    ist; `nein`, wenn bezahlt bis zum Ende oder die Frist noch läuft; `offen`, wenn es vom Karfreitag abhängt. -/
def verzug (faellig : Bool) (aufforderung : Datum) (zahlung : Option Datum) (heute : Datum) : Wertung :=
  if !faellig then .nein
  else
    match zahlungsfrist aufforderung with
    | none => .offen
    | some e =>
      let tag := zahlung.getD heute
      if zaehlbar tag then (e.rechtzeitig (Datum.toTag tag)).nicht else .offen

/-- Ein Vorfall nach § 21. -/
inductive AustrittsVorfall where
  | angriff (wer : Handelnder) (gut : AustrittsGut) (opfer : AustrittsOpfer) (schutzVerweigert : Bool)
      (strafbar geringfuegig : Wertung)
  /-- Entgelt ungebührlich verkürzt oder vorenthalten (Wertung). -/
  | entgeltVorenthalten (ungebuehrlich : Wertung)
  /-- Fällige Forderung trotz Aufforderung nicht binnen acht Tagen bezahlt. -/
  | zahlungsverzug (faellig : Bool) (aufforderung : Datum) (zahlung : Option Datum) (heute : Datum)
  | wohnungGeschmaelert (geschmaelert : Bool)
  | vertragsverletzung (wesentlich : Wertung)

/-- Erfüllt der Vorfall einen benannten Austrittsgrund? -/
def austrittBenannt : AustrittsVorfall → Wertung
  | .angriff w g o s b k => austrittZ1 w g o s b k
  | .entgeltVorenthalten u => u
  | .zahlungsverzug f a z h => verzug f a z h
  | .wohnungGeschmaelert g => Wertung.ofBool g
  | .vertragsverletzung w => w

/-- § 21: Berechtigt ein wichtiger Grund zum Austritt? `ja` oder `offen`, nie `nein` („insbesondere“). -/
def austrittsgrund (vorfaelle : List AustrittsVorfall) : Wertung :=
  if vorfaelle.any (fun v => decide (austrittBenannt v = .ja)) then .ja else .offen

/-- **Satz (nie ein Nein, Austritt):** Das Modell verneint einen Austritt nie. -/
theorem austritt_nie_nein (vs : List AustrittsVorfall) : austrittsgrund vs ≠ .nein := by
  unfold austrittsgrund
  split <;> simp

example : austrittsgrund [.entgeltVorenthalten .ja] ≠ .nein := austritt_nie_nein _

/-- **Satz (Handlungen Dritter nur bei verweigertem Schutz):** Ohne verweigerten Schutz begründet die Handlung eines
    Stellvertreters, Angehörigen oder Hausbewohners keinen benannten Austrittsgrund nach Z 1. -/
theorem dritte_nur_mit_verweigertem_schutz (w : Handelnder) (hw : w ≠ .hauseigentuemer) (g : AustrittsGut)
    (o : AustrittsOpfer) (s k : Wertung) : austrittZ1 w g o false s k = .nein := by
  cases w <;> first
    | exact absurd rfl hw
    | (simp [austrittZ1, Wertung.ofBool, Wertung.und])

example : austrittZ1 .hausbewohner .ehre .hausbesorger false .ja .nein = .nein :=
  dritte_nur_mit_verweigertem_schutz .hausbewohner (by decide) .ehre .hausbesorger .ja .nein

set_option maxRecDepth 20000 in
/-- **Beispiele (acht Tage, Grenzen):** Aufforderung am Montag, 2. März 2026: Fristende Dienstag, 10. März; Zahlung an diesem Tag
    rechtzeitig, am 11. März verspätet; unbezahlt am 10. noch kein Verzug, am 11. schon. Aufforderung am Freitag, 10. April 2026:
    der achte Tag ist Samstag, 18. April, die Frist endet Montag, 20. April (Art 5 EuFrÜb). -/
theorem hbg_zahlungsverzug_beispiele :
    verzug true ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 4, 1⟩ = .nein ∧
    verzug true ⟨2026, 3, 2⟩ (some ⟨2026, 3, 11⟩) ⟨2026, 4, 1⟩ = .ja ∧
    verzug true ⟨2026, 3, 2⟩ none ⟨2026, 3, 10⟩ = .nein ∧ verzug true ⟨2026, 3, 2⟩ none ⟨2026, 3, 11⟩ = .ja ∧
    verzug false ⟨2026, 3, 2⟩ none ⟨2026, 3, 30⟩ = .nein ∧
    verzug true ⟨2026, 4, 10⟩ (some ⟨2026, 4, 20⟩) ⟨2026, 5, 1⟩ = .nein ∧
    verzug true ⟨2026, 4, 10⟩ (some ⟨2026, 4, 21⟩) ⟨2026, 5, 1⟩ = .ja ∧
    verzug true ⟨1999, 12, 31⟩ none ⟨2026, 5, 1⟩ = .offen := by decide

/-- **Beispiele (§ 21):** Ehrverletzung des Eigentümers gegen einen Angehörigen des Hausbesorgers; Handlung eines Bewohners nur
    bei verweigertem Schutz; geringfügige zählt nicht; Schmälerung der Wohnung genügt; ohne Vorfall offen. -/
theorem hbg_austritt_beispiele :
    austrittZ1 .hauseigentuemer .ehre .angehoerigerDesHausbesorgers false .ja .nein = .ja ∧
    austrittZ1 .hausbewohner .koerperlicheSicherheit .hausbesorger true .ja .nein = .ja ∧
    austrittZ1 .hausbewohner .koerperlicheSicherheit .hausbesorger false .ja .nein = .nein ∧
    austrittZ1 .hauseigentuemer .koerperlicheSicherheit .hausbesorger false .ja .ja = .nein ∧
    austrittZ1 .hauseigentuemer .sonstiges .hausbesorger false .ja .nein = .nein ∧
    austrittsgrund [.wohnungGeschmaelert true] = .ja ∧ austrittsgrund [.wohnungGeschmaelert false] = .offen ∧
    austrittsgrund [.vertragsverletzung .offen] = .offen ∧ austrittsgrund [] = .offen := by decide

end AustrianLawLean.HbG.Entlassung
