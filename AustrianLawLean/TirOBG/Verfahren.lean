import AustrianLawLean.TirOBG.Bewilligung
import AustrianLawLean.Ortsbild.Anzeige
import AustrianLawLean.Ortsbild.Fristablauf

/-!
# Tiroler Stadt- und Ortsbildschutzgesetz 2021 (SOG 2021): Voraussetzungen, Solarfiktion und Herstellung des gesetzmäßigen Zustandes

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 20000845, abgerufen am 25. Dezember 2026. § 5 (`LTI40055122`), § 7
(`LTI40051494`), § 19 (`LTI40055124`), § 21 (`LTI40055125`), § 22 (`LTI40051497`), § 23a (`LTI40055127`), § 24
(`LTI40049833`), § 25 (`LTI40045077`).

Zitate:
* **§ 5 Abs 3:** „Die Behörde hat über Vorhaben zur Anbringung von Solarenergieanlagen mit einer Engpassleistung von maximal
  11 kW spätestens innerhalb von einem Monat nach dem Einlangen des vollständigen Bauansuchens zu entscheiden. Ergeht innerhalb
  dieser Frist keine Entscheidung der Behörde, so gilt die Genehmigung als erteilt, sofern die Kapazität der Solarenergieanlage
  die bestehende Kapazität des Anschlusses an das Verteilernetz nicht übersteigt.“
* **§ 7 Abs 1 lit c:** „wenn die prägende Wirkung des Gebäudes auf das Stadt- oder Ortsbild erhalten bleibt“.
* **§ 19 Abs 2 Satz 2:** „Der Abbruch von denkmalgeschützten Gebäuden oder Gebäudeteilen, für deren Abbruch eine rechtskräftige
  denkmalschutzrechtliche Bewilligung nicht vorliegt, ist nicht zulässig.“
* **§ 21 Abs 3 Satz 1:** „Der Inhaber der Bewilligung hat nach deren Erlöschen allfällige bereits errichtete Teile des Vorhabens
  unverzüglich zu beseitigen und den ursprünglichen Zustand wiederherzustellen.“
* **§ 24 Abs 1 Satz 4:** „Wird innerhalb eines Monats nach der Untersagung oder Einstellung der weiteren Ausführung nicht
  nachträglich um die Erteilung der Bewilligung angesucht oder wird diese versagt, so hat die Behörde dem Verantwortlichen je
  nach der Lage des Falles die Beseitigung der Anlage oder die Wiederherstellung des früheren Zustandes aufzutragen.“
* **§ 25 Satz 1:** „Charakteristische Gebäude sowie Gebäude und sonstige bauliche Anlagen in Ensembleschutzzonen sind vom
  Eigentümer oder vom Bauberechtigten in ihren für sie typischen architektonischen Elementen zu erhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* § 5 Abs 3 und § 23a Abs 2 (Schutzzone) sind wortgleich in ihrer Rechtsfolge; `solarfiktion` gilt für beide. Die Monatsfrist ist
  eine Entscheidungsfrist der Behörde: ob sie an einem freien Tag weiterläuft, ist `offen` (`Ortsbild.Anzeige`). Ergeht die
  Entscheidung innerhalb der Frist, gibt es keine Fiktion.
* § 24 Abs 1 Satz 4: Die Monatsfrist ab Untersagung oder Einstellung wird nach § 33 Abs 2 AVG und Art 5 EuFrÜb gerechnet
  (`Grundlagen.Fristende.endeAvgOderArt5`); ebenso die von der Behörde gesetzte Frist des Abs 2.
* § 24 Abs 2 letzter Satz: Für Werbeeinrichtungen nach § 17 Abs 1 lit f gilt § 57 Tiroler Bauordnung 2022; das Modell antwortet
  dann nicht (`nichtGeregelt`).

## Geltungsbeginn

Wie in `TirOBG.Bewilligung` (`TirOBG.Bewilligung.geltungsbeginn`, 7. Juli 2026). Vor diesem Tag geben alle Funktionen `none`.
Gelesen: § 45 (Übergangsbestimmungen).

## Rechtsprechung

Abgefragt am 25. 12. 2026: `StadtOrtsbildSchG Tir 2021 §24` bei `Lvwg` 0 Treffer, `StadtOrtsbildSchG Tir 2003 §36` bei `Vwgh`
0 Treffer.

## Befunde

* **Solar nur bis 11 kW:** Darüber entsteht durch Schweigen keine Genehmigung (`keine_fiktion_ueber_11kw`).
* **Ein zu starkes Netz hindert die Fiktion nicht, ein zu schwaches schon** (`anschluss_grenze`).
* **Ohne Untersagung läuft die Monatsfrist des § 24 Abs 1 nicht** (`ohne_untersagung_kein_auftrag`).
* **Denkmalschutz ohne Bewilligung verbietet den Abbruch, gleich wie wenig das Ortsbild leidet** (`denkmal_ohne_bewilligung`).

## Nicht modelliert

* § 7 Abs 2 verweist auf §§ 21 bis 25 (für § 25 in `instandsetzungsauftrag` berücksichtigt).
* Die Verweise auf die Tiroler Bauordnung 2022 in § 21 Abs 2 und § 23a Abs 3 (Baubeginn,
  Vollendung, Erlöschen); § 19 Abs 3 ist `TirOBG.Bewilligung.anlageBewilligen`.
* § 24 wird nur für die Fälle gerechnet, in denen eine Bewilligung erforderlich ist; dass er nach § 7 Abs 2 schon ab der
  Mitteilung nach § 6 Abs 1 gilt, ist Teil der Eingabe `ohneBewilligung`.
* § 21 Abs 1 (Befristung, Auflagen, Bedingungen) und § 24 Abs 2 Satz 3 (sinngemäße Anwendung des § 4 Abs 3).
* § 22 Abs 1 bis 4 und 6 bis 8 (Form, Unterlagen, Gutachten), § 24 Abs 4 (Gutachten), § 26 bis § 42 (Beirat, Förderung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 19, 21, 22, 23a, 24, 25 Tiroler Stadt- und Ortsbildschutzgesetz 2021 | `keine_fiktion_ueber_11kw`, `denkmal_ohne_bewilligung`

namespace AustrianLawLean.TirOBG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.TirOBG.Bewilligung (geltend geltungsbeginn)
open AustrianLawLean.Ortsbild.Anzeige (nachFristablauf fristende)
open AustrianLawLean.Ortsbild.Fristablauf

/-! ## § 5 Abs 3 und § 23a Abs 2: Genehmigungsfiktion für kleine Solaranlagen -/

/-- Ergebnis für die Solaranlage am Tag `heute`. -/
inductive Solar where
  /-- Die Genehmigung gilt als erteilt. -/
  | giltAlsErteilt
  /-- Keine Fiktion: über 11 kW, Anschlusskapazität überschritten oder rechtzeitig entschieden. -/
  | keineFiktion
  /-- Die Frist läuft noch. -/
  | laeuft
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 3: `eingang`: Einlangen des vollständigen Bauansuchens; `leistungW`: Engpassleistung in Watt; `anlageW`,
`anschlussW`: Kapazität der Anlage und des Netzanschlusses; `entschiedenAm`: Tag der Entscheidung. `none`: Eingang vor
`geltungsbeginn`. -/
def solarfiktion (eingang : Datum) (leistungW anlageW anschlussW : Nat) (entschiedenAm : Option Datum) (heute : Datum) :
    Option Solar :=
  geltend eingang <|
    if 11000 < leistungW ∨ anschlussW < anlageW then .keineFiktion
    else
      let e := fristende (Datum.plusMonate eingang 1)
      match entschiedenAm with
      | some d =>
        if d.jahr < 2000 then .offen
        else if d.toTag ≤ e.frueh then .keineFiktion
        else if d.toTag ≤ e.spaet then .offen
        else .giltAlsErteilt
      | none =>
        match nachFristablauf e heute.toTag with
        | .ja => .giltAlsErteilt
        | .nein => .laeuft
        | .offen => .offen

/-- **Über 11 kW nie:** Gleich, wie lange die Behörde schweigt. -/
theorem keine_fiktion_ueber_11kw (e h : Datum) (l a s : Nat) (d : Option Datum) (hl : 11000 < l)
    (hg : ¬ e.toTag < geltungsbeginn.toTag) : solarfiktion e l a s d h = some .keineFiktion := by
  unfold solarfiktion geltend
  rw [ite_eq_right hg, ite_eq_left (Or.inl hl)]

/-- **Die Anschlusskapazität ist eine harte Grenze:** Übersteigt die Anlage sie auch nur um ein Watt, keine Fiktion; bis zur
Gleichheit ist sie unschädlich. -/
theorem anschluss_grenze (e h : Datum) (l s : Nat) (d : Option Datum) (hg : ¬ e.toTag < geltungsbeginn.toTag) :
    solarfiktion e l (s + 1) s d h = some .keineFiktion := by
  unfold solarfiktion geltend
  rw [ite_eq_right hg, ite_eq_left (Or.inr (Nat.lt_succ_self s))]

/-- **Bis zur Gleichheit unschädlich:** Bis 11 kW und mit einer Anlage gleich dem Netzanschluss tritt nach ungenütztem Fristablauf
die Fiktion ein. -/
theorem anschluss_gleich_unschaedlich (e h : Datum) (l s : Nat) (hl : l ≤ 11000) (hg : ¬ e.toTag < geltungsbeginn.toTag)
    (hf : nachFristablauf (fristende (Datum.plusMonate e 1)) h.toTag = .ja) :
    solarfiktion e l s s none h = some .giltAlsErteilt := by
  unfold solarfiktion geltend
  have hn : ¬ (11000 < l ∨ s < s) := by omega
  rw [ite_eq_right hg, ite_eq_right hn]
  simp only [hf]

/-! ## § 7 Abs 1 und § 19 Abs 1 und 2: Bewilligungsvoraussetzungen -/

/-- Art des Vorhabens an einem charakteristischen Gebäude (§ 5 Abs 1). -/
inductive Art where
  | zubau
  | umbau
  /-- Andere Maßnahme; `antenneOderSolar`: die Ausweichregel (`keineAlternative`) gilt nur für Antennen- und Solaranlagen (lit c Z 1 und 4). -/
  | sonstige (antenneOderSolar : Bool)
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Ist zu bewilligen? `fuegtSichEin`: Zubau fügt sich in das bestehende Gebäude ein (lit a); `elementeErhalten`
(lit b, mit Zusammenhang im Inneren); `wirkungErhalten` (lit c); für Antennen und Solar genügt auch `imWesentlichen` und kein
weniger beeinträchtigender Standort, der rechtlich, technisch und wirtschaftlich vertretbar ist (`keineAlternative`). `none`:
vor `geltungsbeginn`. -/
def erteilenGebaeude (stichtag : Datum) (art : Art) (fuegtSichEin elementeErhalten wirkungErhalten imWesentlichen
    keineAlternative : Wertung) : Option Wertung :=
  geltend stichtag <|
    match art with
    | .zubau => fuegtSichEin
    | .umbau => elementeErhalten
    | .sonstige false => wirkungErhalten
    | .sonstige true => Wertung.oder wirkungErhalten (Wertung.und imWesentlichen keineAlternative)

/-- **Die Ausweichregel hilft nur Antennen und Solar:** Für andere Maßnahmen zählt allein, ob die Wirkung erhalten bleibt. -/
theorem ausweichregel_nur_anlagen (stichtag : Datum) (f e w i a i' a' : Wertung) :
    erteilenGebaeude stichtag (.sonstige false) f e w i a = erteilenGebaeude stichtag (.sonstige false) f e w i' a' := rfl

/-- Welche lit des § 19 Abs 1 trifft das Vorhaben? -/
inductive Zonenvorhaben where
  /-- Neubau, Umbau oder sonstige Änderung eines nicht charakteristischen Gebäudes: lit a. -/
  | gebaeude
  /-- Zubau zu einem charakteristischen Gebäude: lit a **und** b. -/
  | zubauCharakteristisch
  /-- Umbau oder sonstige Änderung eines charakteristischen Gebäudes: lit a **und** c. -/
  | umbauCharakteristisch
  /-- Kein Gebäudevorhaben der lit a bis c: nur die Gepräge-Voraussetzung. -/
  | sonstiges
  /-- Andere bauliche Maßnahme (§ 17 Abs 1 lit d) an einem charakteristischen Gebäude: § 17 Abs 2 mit § 7 Abs 1 lit c. -/
  | andereMassnahmeCharakteristisch
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und § 20: Ist in der Schutzzone zu erteilen? Das Gepräge darf nicht beeinträchtigt sein, dazu lit a (`strassenbild`:
Einfügen in Straßenbild, Dachlandschaft, Baufluchten, Bauhöhen und Fassaden) und bei charakteristischen Gebäuden überdies lit b oder c
(`gebaeude`). In der Ensembleschutzzone (§ 20) müssen auch Sichtbeziehungen und Raumwirkungen gewahrt sein. Gilt nicht für
Antennen nach § 17 Abs 1 lit d Z 1 und lit g und Solaranlagen nach lit d Z 4 (§ 19 Abs 3). `none`: vor `geltungsbeginn`. -/
def erteilenZone (stichtag : Datum) (v : Zonenvorhaben) (ensembleschutzzone : Bool)
    (beeintraechtigt strassenbild gebaeude sichtbeziehungenGewahrt : Wertung) : Option Wertung :=
  geltend stichtag <|
    let lit : Wertung := match v with
      | .gebaeude => strassenbild
      | .zubauCharakteristisch | .umbauCharakteristisch => Wertung.und strassenbild gebaeude
      | .sonstiges => .ja
      | .andereMassnahmeCharakteristisch => gebaeude
    let ensemble : Wertung := if ensembleschutzzone then sichtbeziehungenGewahrt else .ja
    Wertung.und (Wertung.und (Wertung.nicht beeintraechtigt) lit) ensemble

/-- **Charakteristisch braucht beides:** Fügt sich der Zubau nicht ins Straßenbild ein, hilft auch die beste Einfügung ins Gebäude
nicht. -/
theorem zubau_braucht_strassenbild (stichtag : Datum) (e : Bool) (b g s : Wertung) (hg : ¬ stichtag.toTag < geltungsbeginn.toTag) :
    erteilenZone stichtag .zubauCharakteristisch e b .nein g s = some .nein := by
  unfold erteilenZone geltend
  rw [ite_eq_right hg]
  cases e <;> cases b <;> cases g <;> cases s <;> rfl

/-- § 19 Abs 2 und § 20: Abbruch eines **nicht** charakteristischen Gebäudes in der Schutzzone oder Ensembleschutzzone. `denkmal`:
denkmalgeschützt; `denkmalBewilligt`: rechtskräftige denkmalschutzrechtliche Bewilligung liegt vor; in der Ensembleschutzzone
müssen auch Sichtbeziehungen und Raumwirkungen gewahrt sein. `none`: vor `geltungsbeginn`. -/
def abbruchZone (stichtag : Datum) (denkmal denkmalBewilligt ensembleschutzzone : Bool)
    (beeintraechtigt sichtbeziehungenGewahrt : Wertung) : Option Wertung :=
  geltend stichtag <|
    if denkmal && !denkmalBewilligt then .nein
    else Wertung.und (Wertung.nicht beeintraechtigt) (if ensembleschutzzone then sichtbeziehungenGewahrt else .ja)

/-- **Denkmalschutz geht vor:** Ohne rechtskräftige Bewilligung darf nicht abgebrochen werden, auch wenn nichts beeinträchtigt
wird. -/
theorem denkmal_ohne_bewilligung (stichtag : Datum) (e : Bool) (b s : Wertung) (hg : ¬ stichtag.toTag < geltungsbeginn.toTag) :
    abbruchZone stichtag true false e b s = some .nein := by
  unfold abbruchZone geltend
  rw [ite_eq_right hg]
  rfl

/-! ## § 21 Abs 3 und § 22 Abs 5 -/

/-- § 21 Abs 3: Nach dem Erlöschen der Bewilligung sind bereits errichtete Teile zu beseitigen; kommt der Inhaber dem nicht nach,
hat die Behörde es mit Bescheid aufzutragen. Ergebnis: Ist ein Auftrag zu erlassen? Angenommen ist, dass kein Bau- oder
Straßenbauverfahren geführt wird (§ 23 Abs 3). `none`: vor `geltungsbeginn`. -/
def beseitigungsauftragNachErloeschen (stichtag : Datum) (erloschen errichteteTeile beseitigt wiederhergestellt : Bool) :
    Option Bool :=
  geltend stichtag (erloschen && errichteteTeile && !(beseitigt && wiederhergestellt))

/-- § 22 Abs 5: Darf die Behörde den elektronischen Antrag zurückweisen? Nur wenn verlangte physische Ausfertigungen nicht
fristgerecht kamen **und** das Verfahren deshalb nicht fortgesetzt werden kann. `none`: vor `geltungsbeginn`. -/
def zurueckweisenDarf (stichtag : Datum) (ausfertigungenVerlangt fristgerechtUebermittelt fortsetzbar : Bool) : Option Bool :=
  geltend stichtag (ausfertigungenVerlangt && !fristgerechtUebermittelt && !fortsetzbar)

/-! ## § 24: Herstellung des gesetzmäßigen Zustandes -/

/-- Was hat die Behörde aufzutragen? -/
inductive Auftrag where
  /-- Weitere Ausführung untersagen (Abs 1 Satz 1). -/
  | untersagen
  /-- Beseitigung oder Wiederherstellung (Abs 1 Satz 4, Abs 2 Satz 2). -/
  | beseitigen
  /-- Frist zum nachträglichen Ansuchen setzen (Abs 2 Satz 1). -/
  | fristSetzen
  /-- Die Frist läuft, oder über das Ansuchen ist noch nicht entschieden. -/
  | abwarten
  | keiner
  /-- Werbeeinrichtungen nach § 17 Abs 1 lit f: § 57 Tiroler Bauordnung 2022. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 1: Ausführung ohne die erforderliche Bewilligung, **während sie läuft**. `untersagtAm`: Tag der Untersagung oder
Einstellung, `none`: noch nicht; `angesuchtAm`: nachträgliches Ansuchen; `versagt`: die Bewilligung wurde versagt. Bei Untersagung vor 2000 rechnet die
Tageszählung nicht: `offen`. Angenommen ist, dass kein Bau- oder Straßenbauverfahren geführt wird (§ 23 Abs 3: dann gilt an
Stelle des § 24 das Baurecht). `none`: vor `geltungsbeginn`. -/
def auftragBeiAusfuehrung (heute : Datum) (ohneBewilligung : Bool) (untersagtAm angesuchtAm : Option Datum)
    (versagt : Bool) : Option Auftrag :=
  geltend heute <|
    if !ohneBewilligung then .keiner
    else match untersagtAm with
      | none => .untersagen
      | some u =>
        if versagt then .beseitigen
        else if u.jahr < 2000 then .offen
        else match versaeumt (endeAvgOderArt5 (Datum.plusMonate u 1)) angesuchtAm heute with
          | .ja => .beseitigen
          | .nein => .abwarten
          | .offen => .offen

/-- **Ohne Untersagung läuft keine Frist:** Solange nicht untersagt ist, kommt nie ein Beseitigungsauftrag, sondern zuerst die
Untersagung. -/
theorem ohne_untersagung_kein_auftrag (h : Datum) (a : Option Datum) (v : Bool) (hg : ¬ h.toTag < geltungsbeginn.toTag) :
    auftragBeiAusfuehrung h true none a v = some .untersagen := by
  unfold auftragBeiAusfuehrung geltend
  rw [ite_eq_right hg]
  rfl

/-- § 24 Abs 2 und 3: Das Vorhaben ist **ausgeführt**. `bewilligungsbeduerftigeAbweichung`: bei einer Abweichung von der
Bewilligung, ob die Abweichung selbst eine Bewilligung nach § 17 Abs 1 oder § 18 Abs 1 gebraucht hätte (Abs 3; `true` auch für
die Ausführung ganz ohne Bewilligung); `werbeeinrichtungLitF`: § 17 Abs 1 lit f. `fristBis`: von der Behörde gesetztes Fristende,
`none`: noch nicht gesetzt. Bei Fristende vor 2000: `offen`. Angenommen ist, dass kein Bau- oder
Straßenbauverfahren geführt wird (§ 23 Abs 3). `none`: vor `geltungsbeginn`. -/
def auftragNachAusfuehrung (heute : Datum) (bewilligungsbeduerftigeAbweichung werbeeinrichtungLitF : Bool)
    (fristBis angesuchtAm : Option Datum) (versagt : Bool) : Option Auftrag :=
  geltend heute <|
    if !bewilligungsbeduerftigeAbweichung then .keiner
    else if werbeeinrichtungLitF then .nichtGeregelt
    else if versagt then .beseitigen
    else match fristBis with
      | none => if angesuchtAm.isSome then .abwarten else .fristSetzen
      | some f =>
        if f.jahr < 2000 then .offen else
        match versaeumt (endeAvgOderArt5 f) angesuchtAm heute with
        | .ja => .beseitigen
        | .nein => .abwarten
        | .offen => .offen

/-! ## § 25: Erhaltung -/

/-- § 25 (mit § 7 Abs 2 und § 18 Abs 1): Hat die Behörde Instandsetzungsmaßnahmen aufzutragen? Charakteristische Gebäude und
Anlagen in Ensembleschutzzonen; `vorlaeufig`: schon ab Zustellung der Mitteilung nach § 6 Abs 1 (§ 7 Abs 2) oder während der
vorläufigen Bewilligungspflicht für im Entwurf als charakteristisch festgelegte Gebäude und für Ensembleschutzzonen (§ 18 Abs 1);
`erhalten`: die typischen architektonischen Elemente sind erhalten. `none`: vor `geltungsbeginn`. -/
def instandsetzungsauftrag (stichtag : Datum) (charakteristisch ensembleschutzzone vorlaeufig : Bool) (erhalten : Wertung) :
    Option Wertung :=
  geltend stichtag (if charakteristisch || ensembleschutzzone || vorlaeufig then Wertung.nicht erhalten else .nein)

/-! ## Grenzfälle -/

/-- Beispiele zu § 5 Abs 3: Ansuchen am Montag, 1. Februar 2027, Frist bis Montag, 1. März: am 1. März läuft sie, am 2. März gilt die
Genehmigung als erteilt; 11 000 W ja, 11 001 W nicht; Anlage gleich Anschluss ja. -/
example : let e : Datum := ⟨2027, 2, 1⟩
    solarfiktion e 11000 8000 8000 none ⟨2027, 3, 1⟩ = some .laeuft ∧
    solarfiktion e 11000 8000 8000 none ⟨2027, 3, 2⟩ = some .giltAlsErteilt ∧
    solarfiktion e 11001 8000 8000 none ⟨2027, 3, 2⟩ = some .keineFiktion ∧
    solarfiktion e 11000 8001 8000 none ⟨2027, 3, 2⟩ = some .keineFiktion ∧
    solarfiktion e 10000 8000 9000 (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ = some .keineFiktion ∧
    solarfiktion e 10000 8000 9000 (some ⟨2027, 3, 2⟩) ⟨2027, 4, 1⟩ = some .giltAlsErteilt := by decide +kernel

example : solarfiktion ⟨2027, 2, 1⟩ 20000 1 1 none ⟨2028, 1, 1⟩ = some .keineFiktion :=
  keine_fiktion_ueber_11kw _ _ _ _ _ _ (by decide) (by decide +kernel)

example : solarfiktion ⟨2027, 2, 1⟩ 5000 5001 5000 none ⟨2028, 1, 1⟩ = some .keineFiktion :=
  anschluss_grenze _ _ _ _ _ (by decide +kernel)

example : solarfiktion ⟨2027, 2, 1⟩ 11000 8000 8000 none ⟨2027, 3, 2⟩ = some .giltAlsErteilt :=
  anschluss_gleich_unschaedlich _ _ _ _ (by decide) (by decide +kernel) (by decide +kernel)

/-- Beispiele zu §§ 7 und 19. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    erteilenGebaeude t .zubau .ja .nein .nein .nein .nein = some .ja ∧
    erteilenGebaeude t .umbau .ja .nein .ja .ja .ja = some .nein ∧
    erteilenGebaeude t (.sonstige true) .nein .nein .nein .ja .ja = some .ja ∧
    erteilenGebaeude t (.sonstige false) .nein .nein .nein .ja .ja = some .nein ∧
    erteilenGebaeude t (.sonstige true) .nein .nein .nein .ja .nein = some .nein ∧
    erteilenZone t .gebaeude false .nein .ja .nein .nein = some .ja ∧
    erteilenZone t .umbauCharakteristisch false .nein .ja .nein .nein = some .nein ∧
    erteilenZone t .umbauCharakteristisch false .nein .ja .ja .nein = some .ja ∧
    erteilenZone t .gebaeude true .nein .ja .ja .nein = some .nein ∧
    erteilenZone t .sonstiges false .ja .ja .ja .ja = some .nein ∧
    erteilenZone t .gebaeude false .nein .offen .ja .ja = some .offen ∧
    abbruchZone t false false false .nein .nein = some .ja ∧ abbruchZone t true true false .nein .nein = some .ja ∧
    abbruchZone t false false false .ja .ja = some .nein ∧
    abbruchZone t false false true .nein .nein = some .nein ∧
    erteilenZone t .andereMassnahmeCharakteristisch false .nein .nein .nein .nein = some .nein := by decide +kernel

example : abbruchZone ⟨2027, 1, 4⟩ true false false .nein .ja = some .nein := denkmal_ohne_bewilligung _ _ _ _ (by decide +kernel)

example : erteilenGebaeude ⟨2027, 1, 4⟩ (.sonstige false) .ja .ja .nein .ja .ja
    = erteilenGebaeude ⟨2027, 1, 4⟩ (.sonstige false) .ja .ja .nein .nein .nein := ausweichregel_nur_anlagen _ _ _ _ _ _ _ _

/-- Beispiele zu §§ 21, 22, 24 und 25: Untersagung am Montag, 4. Jänner 2027: ohne Ansuchen bis 4. Februar abwarten, am 5. Februar
Beseitigung. -/
example : let u : Datum := ⟨2027, 1, 4⟩
    auftragBeiAusfuehrung ⟨2027, 2, 4⟩ true (some u) none false = some .abwarten ∧
    auftragBeiAusfuehrung ⟨2027, 2, 5⟩ true (some u) none false = some .beseitigen ∧
    auftragBeiAusfuehrung ⟨2027, 3, 1⟩ true (some u) (some ⟨2027, 2, 4⟩) false = some .abwarten ∧
    auftragBeiAusfuehrung ⟨2027, 1, 5⟩ true (some u) (some ⟨2027, 1, 5⟩) true = some .beseitigen ∧
    auftragBeiAusfuehrung ⟨2027, 1, 5⟩ false none none false = some .keiner := by decide +kernel

example : let h : Datum := ⟨2027, 3, 1⟩
    auftragNachAusfuehrung h true false none none false = some .fristSetzen ∧
    auftragNachAusfuehrung h false false none none false = some .keiner ∧
    auftragNachAusfuehrung h true true none none false = some .nichtGeregelt ∧
    auftragNachAusfuehrung h true false (some ⟨2027, 2, 1⟩) none false = some .beseitigen ∧
    auftragNachAusfuehrung h true false (some ⟨2027, 4, 1⟩) none false = some .abwarten ∧
    auftragNachAusfuehrung h true false none none true = some .beseitigen ∧
    auftragNachAusfuehrung h true false none (some ⟨2027, 2, 1⟩) false = some .abwarten := by decide +kernel

example : auftragBeiAusfuehrung ⟨2028, 1, 1⟩ true none none false = some .untersagen :=
  ohne_untersagung_kein_auftrag _ _ _ (by decide +kernel)

example : let t : Datum := ⟨2027, 1, 4⟩
    beseitigungsauftragNachErloeschen t true true false false = some true ∧
    beseitigungsauftragNachErloeschen t true true true false = some true ∧
    beseitigungsauftragNachErloeschen t true true true true = some false ∧
    beseitigungsauftragNachErloeschen t false true false false = some false ∧
    zurueckweisenDarf t true false false = some true ∧ zurueckweisenDarf t true false true = some false ∧
    instandsetzungsauftrag t true false false .nein = some .ja ∧
    instandsetzungsauftrag t false true false .offen = some .offen ∧
    instandsetzungsauftrag t false false true .nein = some .ja ∧
    instandsetzungsauftrag t false false false .nein = some .nein := by decide +kernel

/-- Grenztag des Geltungsbeginns: am 6. Juli 2026 nichts geregelt. -/
theorem tir_verfahren_vor_geltungsbeginn_keine_antwort :
    solarfiktion ⟨2026, 7, 6⟩ 5000 1 1 none ⟨2027, 1, 1⟩ = none ∧ abbruchZone ⟨2026, 7, 6⟩ true false false .nein .ja = none ∧
    auftragBeiAusfuehrung ⟨2026, 7, 6⟩ true none none false = none ∧
    erteilenZone ⟨2026, 7, 6⟩ .gebaeude false .nein .ja .ja .ja = none ∧
    erteilenZone ⟨2026, 7, 7⟩ .gebaeude false .nein .ja .ja .ja = some .ja := by decide +kernel

example : erteilenZone ⟨2027, 1, 4⟩ .zubauCharakteristisch false .nein .nein .ja .ja = some .nein :=
  zubau_braucht_strassenbild _ _ _ _ _ (by decide +kernel)

end AustrianLawLean.TirOBG.Verfahren
