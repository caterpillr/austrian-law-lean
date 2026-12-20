import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UStG.Vorsteuer

/-!
# Fahrzeugabgrenzung (Kfz-VO) und Leasing-Aktivposten (EStG § 8 Abs 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, EStG 1988 § 8 (NOR40225594), UStG 1994 § 12 (NOR40263528) und Kfz-VO (BGBl. II Nr. 193/2002) §§ 1 bis 5 (NOR40030727 bis NOR40030731).

§ 8 Abs 6 Z 2 Satz 1 EStG (Auszug): „Wird dem Steuerpflichtigen ein Personenkraftwagen oder Kombinationskraftwagen im Sinne der Z 1 entgeltlich überlassen, gilt folgendes:“

§ 5 Satz 1 Kfz-VO: „Unter einem Kleinbus ist ein Fahrzeug zu verstehen, das ein kastenwagenförmiges Äußeres sowie Beförderungsmöglichkeiten für mehr als sechs Personen (einschließlich des Fahrzeuglenkers) aufweist.“

Das Modul trennt zwei Fragen: Erstens, ob ein Fahrzeug nach der Kfz-VO kein Personen- oder Kombinationskraftwagen ist (Kleinbus, Kleinlastkraftwagen): `bus` und `lastwagen` liefern eine `Einstufung`. Zweitens, wie der Aktivposten beim Leasing eines Pkw oder Kombi fortzuschreiben ist (`leasing`). Beide verbindet die Eingabe der Einstufung bei `leasing`: Ein ausgenommenes Fahrzeug bekommt keinen Aktivposten. Für die Umsatzsteuer meldet `keinPkwFestgestellt`, dass `Fahrzeug.keines` des Moduls `UStG.Vorsteuer` zutrifft.

Alle technischen Merkmale der Kfz-VO (Erscheinungsbild, Ausstattung, die neun Mindesterfordernisse, „werkseitig“) sind Wertungen, die ein Gutachten entscheidet; sie sind Eingaben vom Typ `Wertung` mit dem Ausgang `offen`. Ein verfehlter Test beweist keine Pkw-Einstufung: Ob ein Fahrzeug überhaupt im Pkw- oder Kombi-Bereich liegt, entscheidet § 1 Kfz-VO und liegt vor diesem Modul.

## Rechtsprechung

VwGH 17.10.2017, Ra 2017/15/0069 Rn 12–13 zur Bauform. EuGH C-409/99 zur Beibehaltung von Ausschlüssen ersetzt keine technische Begutachtung.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004570/p8/abs1, 10004570/p8/abs1a, 10004570/p8/abs2-5: Nur die Leasingfortschreibung nach Abs 6 Z 2 ist Gegenstand dieses Moduls; die Absetzung für Abnutzung selbst steht in `EStG.AnlagenUndFahrzeuge` und anderen Modulen.
@nicht-modelliert 10004570/p8/abs6/z1/satz2: Die Gesamtnutzungsdauer von mindestens acht Jahren bei Gebrauchtfahrzeugen steckt in der Eingabe afa (Vergleichs-AfA des Vermieters); das Modul rechnet sie nicht.
@nicht-modelliert 10004570/p8/abs6/z1/satz3: Eine höhere Absetzung bei Ausscheiden des Fahrzeuges ist nicht modelliert; das Modul kennt kein vorzeitiges Ausscheiden.
@nicht-modelliert 10004570/p8/abs6/z1/satz5: Der Zeitpunkt, ab dem die Verordnung erlassen werden konnte, ist ohne Rechenfolge.
@nicht-modelliert 10004873/p12: Der Vorsteuerabzug und die übrigen Absätze des § 12 stehen in `UStG.Vorsteuer`; hier wird nur die Fahrzeugabgrenzung der Z 2 lit b mit `keinPkwFestgestellt` an dieses Modul angeschlossen.

## Befunde

* **Lesart** (`MindestLesart`) — Kfz-VO § 3 Abs 1. Die Fahrzeuge, die vom Aufbau her auch als Pkw oder Kombi gefertigt werden, können nach dem Wortlaut nur bei Vorliegen der Mindesterfordernisse als Kleinlastkraftwagen eingestuft werden. Das ist eine notwendige Bedingung (kein Umkehrschluss); ob die erfüllten Mindesterfordernisse zur Einstufung genügen, bestimmt die Lesart. Bei `hinreichend` gilt ein Fahrzeug mit erfüllten Mindesterfordernissen als ausgenommen, bei `nurNotwendig` bleibt es offen. Die Kleinlastkraftwagen im weiteren Sinn nach § 4 (Kastenwagen, Pritschenwagen, Leichenwagen) sind dagegen ausdrücklich als nicht Personen- oder Kombinationskraftwagen bestimmt (hinreichend unter den Voraussetzungen des § 2) und hängen nicht von der Lesart ab.
* **Annahme** (`bus`) — Kfz-VO § 5. Der Kleinbus braucht ein kastenwagenförmiges Äußeres und mehr als sechs Personen einschließlich des Lenkers; maßgeblich ist die nach Bauart und Größe höchstens zulässige Zahl (Satz 2), nicht die vorhandenen Sitzplätze; der Zweck der Nutzung ist gleichgültig (Satz 3).
* **Annahme** (`leasing`) — EStG § 8 Abs 6 Z 2. Die Eingabe afa ist die Absetzung für Abnutzung des Vermieters nach den Verhältnissen des Mieters; das Modul rechnet weder sie noch den auf die Anschaffungs- oder Herstellungskosten entfallenden Teil des Entgelts und kennt keinen Restbestand am Vertragsende. Ist das Fahrzeug nicht ausgenommen (`Einstufung.verfehlt`), nimmt das Modul an, dass es im Pkw- oder Kombi-Bereich liegt (§ 1 Kfz-VO).
* **Modellgrenze** (`leasing`) — Die Grenze von 80 % gewerblicher Personenbeförderung (Z 1 Satz 1) wird in Basispunkten angegeben (8 000 von 10 000); Werte über 10 000 sind ein Eingabefehler.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 66 Mutanten, 61 gültig, 61 getötet, 0 überlebt, 5 ungültig (Fehler in einer Definition). Satz ohne brechenden Mutanten: `und_eq_ja` (privater Hilfssatz). Definitionen ohne Killer: keine. Nicht mutiert: `beispielLkw`.

## Nicht modelliert

* Die Prüfung der technischen Merkmale selbst, die Vorsteuerausnahmen für Fahrschulen, Vorführwagen und Weiterveräußerung (UStG § 12 Abs 2 Z 2 lit b Satz 1), Krafträder und der Restbestand des Aktivpostens am Vertragsende.
-/
-- Modultabelle: Kleinbus, Kleinlastwagen und Leasing-Aktivposten | `kleinbus_gdw`, `lastwagen_nur_wenn_mindesterfordernisse`, `auch_pkw_braucht_alle_ziffern`, `lesart_entscheidet_bei_auch_pkw`, `aktivposten_bestand`, `aktivposten_regel`, `kleinbus_kein_aktivposten`, `achtzig_prozent_ausserhalb`, `kein_pkw_gdw_ausgenommen`
namespace AustrianLawLean.EStG.Fahrzeugabgrenzung
open AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis der Einstufung eines Fahrzeugs nach der Kfz-VO. Jeder Ausgang ist ein eigener Fall. -/
inductive Einstufung where
  /-- Kleinbus oder Kleinlastkraftwagen: Das Fahrzeug fällt nicht unter die Begriffe Personenkraftwagen und Kombinationskraftwagen (§ 1 Kfz-VO). -/
  | ausgenommen
  /-- Die Prüfung ist verfehlt: Mindestens eine Voraussetzung fehlt. Ob das Fahrzeug dann ein Pkw oder Kombi ist, hängt vom Fahrzeugbereich (§ 1) ab, den dieses Modul nicht prüft. -/
  | verfehlt
  /-- Eine Wertung ist offen oder der Aufbau ist nicht geprüft: noch keine Aussage. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Einstufung aus einer Wertung: ja gleich ausgenommen, nein gleich verfehlt, offen gleich offen. -/
def Einstufung.ofWertung : Wertung → Einstufung
  | .ja => .ausgenommen
  | .nein => .verfehlt
  | .offen => .offen

/-- § 1: Kleinlastkraftwagen und Kleinbusse fallen nicht unter die Begriffe Personenkraftwagen und Kombinationskraftwagen. Dieser Schalter
    sagt für `UStG.Vorsteuer` (Fahrzeug `keines`), ob feststeht, dass das Fahrzeug kein Pkw, Kombi oder Kraftrad im Sinne von § 12 Abs 2 Z 2 lit b UStG ist.
    Nur `ausgenommen` stellt das fest; `verfehlt` und `offen` geben nichts vor (die Art des Fahrzeugs und seine Ausnahmen prüft `UStG.Vorsteuer`).
    @key 20001969/p1
    @key 10004570/p8/abs6/z1/satz4
    @key 10004873/p12/abs2/z2/litb/satz1
    @key 10004873/p12/abs2/z2/litb/satz2 -/
def keinPkwFestgestellt (e : Einstufung) : Bool := decide (e = .ausgenommen)

/-- § 5 Kfz-VO: Kleinbus. Das Äußere muss kastenwagenförmig sein (Wertung) und das Fahrzeug nach Bauart und Größe höchstens zulässig Beförderungsmöglichkeiten für mehr als
    sechs Personen einschließlich des Lenkers haben (Satz 2: die höchstens zulässige Zahl, nicht die vorhandenen Sitzplätze; Satz 3: der Zweck ist gleichgültig).
    Ein bekannt fehlendes Merkmal entscheidet vor einer offenen Wertung.
    @key 20001969/p5 -/
def bus (kasten : Wertung) (kapazitaet : Nat) : Einstufung :=
  Einstufung.ofWertung (kasten.und (Wertung.ofBool (decide (6 < kapazitaet))))

/-- § 2 Kfz-VO: die allgemeinen Voraussetzungen jedes Kleinlastkraftwagens. Beide Sätze sind Wertungen:
    erheblich anderes Erscheinungsbild und erheblich andere Ausstattung als ein Personenfahrzeug (Satz 1), Umbau mit äußerst großem
    technischen und finanziellen Aufwand verbunden und daher wirtschaftlich sinnlos (Satz 2). -/
structure Bauart where
  /-- Satz 1: Das äußere Erscheinungsbild unterscheidet sich erheblich von dem eines der Personenbeförderung dienenden Fahrzeugs. -/
  erscheinung : Wertung
  /-- Satz 1: Die Ausstattung unterscheidet sich erheblich. -/
  ausstattung : Wertung
  /-- Satz 2: Ein Umbau in einen Pkw oder Kombi wäre wirtschaftlich sinnlos. -/
  umbauWirtschaftlichSinnlos : Wertung
  deriving Repr, DecidableEq

/-- Der Aufbau des Fahrzeugs und die darauf bezogenen Mindesterfordernisse. -/
inductive Aufbau where
  /-- Karosserie, die auch als Pkw oder Kombi gefertigt wird (§ 3): werkseitig (Abs 2) und die neun Mindesterfordernisse des Abs 1; Ziffer i + 1
      steht an Stelle i. Ist der Auslöser von Z 7 (seitliche Laderaumtüren) oder Z 9 (Geländefahrzeug ohne Fußmulde) nicht gegeben, ist die bedingte Ziffer mit ja einzugeben. -/
  | auchPkw (werkseitig : Wertung) (ziffer : Fin 9 → Wertung)
  /-- Kastenwagen (§ 4 erster Strich): Bauform (Flügeltüren, höchstens ein kleines Sichtfenster), werkseitig, als Lkw einzustufen. -/
  | kastenwagen (bauform werkseitig lkw : Wertung)
  /-- Pritschenwagen (§ 4 zweiter Strich): Bauform (Führerhaus und offene Ladefläche), werkseitig, als Lkw einzustufen. -/
  | pritschenwagen (bauform werkseitig lkw : Wertung)
  /-- Leichenwagen (§ 4 dritter Strich): Bauweise und Ausstattung unterscheiden sich wesentlich von üblichen Pkw. -/
  | leichenwagen (unterscheidetSich : Wertung)
  /-- Der Aufbau ist nicht geprüft. -/
  | ungeprueft

/-- Alle neun Mindesterfordernisse zusammen (nach Kleene: ein bekanntes Fehlen entscheidet). -/
def alleZiffern (z : Fin 9 → Wertung) : Wertung :=
  (z 0).und ((z 1).und ((z 2).und ((z 3).und ((z 4).und ((z 5).und ((z 6).und ((z 7).und (z 8))))))))

/-- Die Lesart zu § 3 Abs 1: ob erfüllte Mindesterfordernisse zur Einstufung als Kleinlastkraftwagen genügen (Lesart, keine Voreinstellung). -/
inductive MindestLesart where
  /-- Wer alle Mindesterfordernisse erfüllt, gilt als Kleinlastkraftwagen. -/
  | hinreichend
  /-- Die Mindesterfordernisse sind nur notwendig; die Einstufung bleibt offen. -/
  | nurNotwendig
  deriving DecidableEq, Repr

/-- Die Wertung des Aufbaus samt seiner Voraussetzung. -/
def aufbauWert : Aufbau → Wertung
  | .auchPkw w z => w.und (alleZiffern z)
  | .kastenwagen b w l => b.und (w.und l)
  | .pritschenwagen b w l => b.und (w.und l)
  | .leichenwagen u => u
  | .ungeprueft => .offen

/-- Die allgemeinen Voraussetzungen und der Aufbau zusammen. -/
def lastwagenWert (b : Bauart) (a : Aufbau) : Wertung :=
  (b.erscheinung.und (b.ausstattung.und b.umbauWirtschaftlichSinnlos)).und (aufbauWert a)

/-- Kleinlastkraftwagen nach §§ 2 bis 4 Kfz-VO. Ohne die allgemeinen Voraussetzungen des § 2 und die des Aufbaus gibt es keine Ausnahme (nur wenn). Für Karosserien, die auch als
    Pkw gefertigt werden (§ 3), sind die Mindesterfordernisse nur notwendig: Ob sie genügen, entscheidet die Lesart. § 4 stellt Kastenwagen, Pritschenwagen und Leichenwagen unter den
    Voraussetzungen des § 2 ausdrücklich gleich, dort ohne Lesart.
    @key 20001969/p2
    @key 20001969/p3/abs1
    @key 20001969/p3/abs2
    @key 20001969/p4 -/
def lastwagen (l : MindestLesart) (b : Bauart) (a : Aufbau) : Einstufung :=
  match lastwagenWert b a with
  | .nein => .verfehlt
  | .offen => .offen
  | .ja =>
    match a, l with
    | .auchPkw _ _, .nurNotwendig => .offen
    | _, _ => .ausgenommen

/-- Die Grenze der gewerblichen Personenbeförderung in Basispunkten (80 % von 10 000): ab ihr gibt es keinen Aktivposten (Z 1 Satz 1). -/
def achtzigProzentBp : Nat := 8000

/-- Ergebnis der Leasing-Fortschreibung. -/
inductive Leasingfall where
  /-- Der Anteil der gewerblichen Personenbeförderung liegt über 10 000 Basispunkten. -/
  | ungueltig
  /-- Kein Aktivposten: Das Fahrzeug ist ausgenommen, ein Fahrschulkraftfahrzeug oder dient zu mindestens 80 % der gewerblichen Personenbeförderung. -/
  | ausserhalb
  /-- Die Einstufung ist offen; ohne sie lässt sich nicht sagen, ob ein Aktivposten anzusetzen ist. -/
  | einstufungOffen
  /-- Der auf die Anschaffungs- oder Herstellungskosten entfallende Teil des Entgelts fehlt (Eingabe fehlt). -/
  | aufteilungFehlt
  /-- Der neue Aktivposten (Bestand) und der Aufwand dieser Periode, beide in Cent. -/
  | berechnet (bestand aufwand : Nat)
  deriving DecidableEq, Repr

/-- § 8 Abs 6 Z 2 EStG: Aktivposten beim Leasing eines Pkw oder Kombi. Eingaben: die Einstufung des Fahrzeugs, ob es ein Fahrschulkraftfahrzeug ist, der Anteil der gewerblichen
    Personenbeförderung in Basispunkten, der bisherige Aktivposten, der auf die Anschaffungs- oder Herstellungskosten entfallende Teil des Entgelts der Periode
    (Option: fehlt die Aufteilung, gibt es keine Rechnung) und die Absetzung für Abnutzung des Vermieters nach den Verhältnissen des Mieters (Z 1). Übersteigt der Entgeltteil die
    Absetzung, wächst der Aktivposten um den Unterschied; sonst wird er so weit abgeschrieben, dass der Aufwand der Absetzung entspricht, höchstens aber um den vorhandenen Bestand.
    Ein negativer Bestand kann nicht entstehen; die natürliche Subtraktion deckt genau den Fall, dass die Absetzung größer als Bestand plus Entgeltteil ist (dann ist der Aufwand der ganze Betrag).
    @key 10004570/p8/abs6/z1/satz1
    @key 10004570/p8/abs6/z2/satz1
    @key 10004570/p8/abs6/z2/satz2 -/
def leasing (e : Einstufung) (fahrschule : Bool) (befoerderungBp alt : Nat)
    (kostenanteil : Option Nat) (afa : Nat) : Leasingfall :=
  if 10000 < befoerderungBp then .ungueltig
  else if decide (e = .ausgenommen) || fahrschule || achtzigProzentBp ≤ befoerderungBp then .ausserhalb
  else if decide (e = .offen) then .einstufungOffen
  else match kostenanteil with
    | none => .aufteilungFehlt
    | some k => .berechnet (alt + k - afa) (min (alt + k) afa)

/-- **Kleinbus genau dann, wenn:** Ein Fahrzeug ist als Kleinbus ausgenommen genau dann, wenn das kastenwagenförmige Äußere feststeht und mehr als sechs Personen
    einschließlich des Lenkers zugelassen sind (§ 5 Satz 1; bei genau sechs: nein, bei sieben: ja). -/
theorem kleinbus_gdw (k : Wertung) (n : Nat) :
    bus k n = .ausgenommen ↔ k = .ja ∧ 6 < n := by
  cases k <;> by_cases h : 6 < n <;> simp [bus, Einstufung.ofWertung, Wertung.ofBool, Wertung.und, h]

private theorem und_eq_ja {a b : Wertung} : a.und b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [Wertung.und]

/-- **Nur wenn die allgemeinen Voraussetzungen vorliegen:** Ein Kleinlastkraftwagen kommt nur in Betracht, wenn Erscheinungsbild, Ausstattung und Umbausinn feststehen (§ 2 Satz 1 und 2),
    gleich welche Lesart und welcher Aufbau gilt. -/
theorem lastwagen_nur_wenn_mindesterfordernisse (l : MindestLesart) (b : Bauart) (a : Aufbau)
    (h : lastwagen l b a = .ausgenommen) :
    b.erscheinung = .ja ∧ b.ausstattung = .ja ∧ b.umbauWirtschaftlichSinnlos = .ja ∧ aufbauWert a = .ja := by
  have hw : lastwagenWert b a = .ja := by
    revert h
    unfold lastwagen
    generalize lastwagenWert b a = x
    cases x <;> cases a <;> cases l <;> simp
  simp only [lastwagenWert, und_eq_ja] at hw
  exact ⟨hw.1.1, hw.1.2.1, hw.1.2.2, hw.2⟩

/-- **Alle neun Ziffern:** Bei einer Karosserie, die auch als Pkw gefertigt wird, gibt es keine Ausnahme ohne werkseitige Ausführung (§ 3 Abs 2) und ohne Erfüllung jeder der neun
    Mindesterfordernisse (§ 3 Abs 1). -/
theorem auch_pkw_braucht_alle_ziffern (l : MindestLesart) (b : Bauart) (w : Wertung) (z : Fin 9 → Wertung)
    (h : lastwagen l b (.auchPkw w z) = .ausgenommen) :
    w = .ja ∧ ∀ i, z i = .ja := by
  have hw := (lastwagen_nur_wenn_mindesterfordernisse l b _ h).2.2.2
  simp only [aufbauWert, und_eq_ja, alleZiffern] at hw
  obtain ⟨hw, h0, h1, h2, h3, h4, h5, h6, h7, h8⟩ := hw
  refine ⟨hw, ?_⟩
  intro ⟨i, hi⟩
  match i, hi with
  | 0, _ => exact h0
  | 1, _ => exact h1
  | 2, _ => exact h2
  | 3, _ => exact h3
  | 4, _ => exact h4
  | 5, _ => exact h5
  | 6, _ => exact h6
  | 7, _ => exact h7
  | 8, _ => exact h8
  | n + 9, hn => exact absurd hn (by omega)

/-- **Die Lesart entscheidet:** Sind bei einer Karosserie, die auch als Pkw gefertigt wird, alle Voraussetzungen erfüllt, ist das Fahrzeug bei der Lesart hinreichend ausgenommen und bei der Lesart nurNotwendig offen. -/
theorem lesart_entscheidet_bei_auch_pkw (z : Fin 9 → Wertung) (hz : ∀ i, z i = .ja) :
    lastwagen .hinreichend ⟨.ja, .ja, .ja⟩ (.auchPkw .ja z) = .ausgenommen ∧
      lastwagen .nurNotwendig ⟨.ja, .ja, .ja⟩ (.auchPkw .ja z) = .offen := by
  have : alleZiffern z = .ja := by simp [alleZiffern, hz, Wertung.und]
  simp [lastwagen, lastwagenWert, aufbauWert, this, Wertung.und]

/-- **Aktivposten, Bestandsrechnung:** Ist ein Aktivposten berechnet, bleiben Bestand und Aufwand zusammen gleich dem bisherigen Aktivposten plus dem auf die Anschaffungs- oder
    Herstellungskosten entfallenden Entgeltteil. -/
theorem aktivposten_bestand (e : Einstufung) (f : Bool) (bp a k d b w : Nat)
    (h : leasing e f bp a (some k) d = .berechnet b w) : b + w = a + k := by
  unfold leasing at h
  split at h <;> try (simp at h; done)
  split at h <;> try (simp at h; done)
  split at h <;> try (simp at h; done)
  simp only [Leasingfall.berechnet.injEq] at h
  obtain ⟨rfl, rfl⟩ := h
  omega

/-- **Aktivposten, Z 2 Satz 2:** Der Aufwand der Periode ist höchstens die Absetzung, und ein Aktivposten bleibt nur bestehen, wenn der Aufwand der Absetzung entspricht
    (sonst ist der Aktivposten zur Gänze abgeschrieben). -/
theorem aktivposten_regel (e : Einstufung) (f : Bool) (bp a k d b w : Nat)
    (h : leasing e f bp a (some k) d = .berechnet b w) : w ≤ d ∧ (0 < b → w = d) := by
  unfold leasing at h
  split at h <;> try (simp at h; done)
  split at h <;> try (simp at h; done)
  split at h <;> try (simp at h; done)
  simp only [Leasingfall.berechnet.injEq] at h
  obtain ⟨rfl, rfl⟩ := h
  omega

/-- **Ein Kleinbus bekommt keinen Aktivposten:** Ein Fahrzeug, das nach § 5 Kfz-VO als Kleinbus feststeht, liegt außerhalb von § 8 Abs 6 Z 2 (bei gültigem Anteil), gleich was sonst eingegeben wird. -/
theorem kleinbus_kein_aktivposten (n : Nat) (hn : 6 < n) (f : Bool) (bp a d : Nat) (k : Option Nat) (hbp : bp ≤ 10000) :
    leasing (bus .ja n) f bp a k d = .ausserhalb := by
  have : bus .ja n = .ausgenommen := (kleinbus_gdw .ja n).mpr ⟨rfl, hn⟩
  have h1 : ¬ 10000 < bp := by omega
  simp [leasing, this, h1]

/-- **Ab 80 % Personenbeförderung kein Aktivposten:** Dient das Fahrzeug zu mindestens 80 % der gewerblichen Personenbeförderung (8 000 Basispunkte), gibt es keinen Aktivposten; knapp darunter schon (Beispiel). -/
theorem achtzig_prozent_ausserhalb (e : Einstufung) (f : Bool) (bp a d : Nat) (k : Option Nat) (h : 8000 ≤ bp) (hbp : bp ≤ 10000) :
    leasing e f bp a k d = .ausserhalb := by
  have h1 : ¬ 10000 < bp := by omega
  simp [leasing, h1, achtzigProzentBp, h]

/-- **Kein Pkw genau dann, wenn ausgenommen:** Der Schalter für die Umsatzsteuer ist genau bei `ausgenommen` wahr. -/
theorem kein_pkw_gdw_ausgenommen (e : Einstufung) : keinPkwFestgestellt e = true ↔ e = .ausgenommen := by
  simp [keinPkwFestgestellt]

private def beispielLkw : Bauart := ⟨.ja, .ja, .ja⟩

example : bus .ja 6 = .verfehlt ∧ bus .ja 7 = .ausgenommen ∧ bus .nein 7 = .verfehlt ∧ bus .offen 7 = .offen ∧
    bus .offen 6 = .verfehlt ∧ bus .ja 0 = .verfehlt := by decide

example : lastwagen .hinreichend ⟨.nein, .ja, .ja⟩ .ungeprueft = .verfehlt ∧
    lastwagen .hinreichend beispielLkw .ungeprueft = .offen ∧
    lastwagen .hinreichend ⟨.offen, .ja, .ja⟩ (.leichenwagen .ja) = .offen ∧
    lastwagen .hinreichend beispielLkw (.auchPkw .ja (fun _ => .ja)) = .ausgenommen ∧
    lastwagen .nurNotwendig beispielLkw (.auchPkw .ja (fun _ => .ja)) = .offen ∧
    lastwagen .hinreichend beispielLkw (.auchPkw .nein (fun _ => .ja)) = .verfehlt ∧
    lastwagen .hinreichend beispielLkw (.auchPkw .ja (fun i => if i.val = 4 then .nein else .ja)) = .verfehlt ∧
    lastwagen .hinreichend beispielLkw (.auchPkw .ja (fun i => if i.val = 4 then .offen else .ja)) = .offen ∧
    lastwagen .nurNotwendig beispielLkw (.kastenwagen .ja .ja .ja) = .ausgenommen ∧
    lastwagen .hinreichend beispielLkw (.kastenwagen .ja .nein .ja) = .verfehlt ∧
    lastwagen .hinreichend beispielLkw (.pritschenwagen .ja .ja .nein) = .verfehlt ∧
    lastwagen .nurNotwendig beispielLkw (.leichenwagen .ja) = .ausgenommen ∧
    lastwagen .hinreichend beispielLkw (.leichenwagen .nein) = .verfehlt := by decide

example : leasing .verfehlt false 7999 0 (some 12000) 10000 = .berechnet 2000 10000 ∧
    leasing .verfehlt false 8000 0 (some 12000) 10000 = .ausserhalb ∧
    leasing .verfehlt false 10001 0 (some 12000) 10000 = .ungueltig ∧
    leasing .verfehlt true 0 0 (some 12000) 10000 = .ausserhalb ∧
    leasing .ausgenommen false 0 0 (some 12000) 10000 = .ausserhalb ∧
    leasing .offen false 0 0 (some 12000) 10000 = .einstufungOffen ∧
    leasing .offen true 0 0 (some 12000) 10000 = .ausserhalb ∧
    leasing .verfehlt false 0 0 none 10000 = .aufteilungFehlt ∧
    leasing .verfehlt false 0 0 (some 9000) 10000 = .berechnet 0 9000 ∧
    leasing .verfehlt false 0 2000 (some 9000) 10000 = .berechnet 1000 10000 ∧
    leasing .verfehlt false 0 0 (some 10000) 10000 = .berechnet 0 10000 ∧
    leasing .verfehlt false 0 500 (some 100) 10000 = .berechnet 0 600 := by decide
end AustrianLawLean.EStG.Fahrzeugabgrenzung
