import AustrianLawLean.GSVG.Freiwillig
import AustrianLawLean.BSVG.Pflicht

/-!
# BSVG: freiwillige Versicherung und Formalversicherung (§§ 8 bis 12)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 8 (`NOR40178508`), § 9
(`NOR40114609`), § 10 (`NOR40006020`), § 10a (`NOR40060099`), § 11 (`NOR40167812`), § 12 (`NOR40060100`). BGBl. I Nr.
146/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 8 Abs 1 Satz 1 BSVG:** „wenn sie in den vorangegangenen zwölf Monaten mindestens 26 Wochen oder unmittelbar vorher
  mindestens sechs Wochen nach diesem oder einem anderen Bundesgesetz krankenversichert waren.“
* **§ 8 Abs 2 Satz 1 BSVG:** „binnen sechs Monaten nach dem Ausscheiden aus der Pflichtversicherung geltend zu machen.“
* **§ 9 Abs 3 Satz 1 BSVG:** „bis zum Ende des sechsten auf das Ausscheiden aus der Pflichtversicherung bzw. auf das Ende des
  Anspruches auf die laufende Leistung folgenden Monates geltend zu machen.“
* **§ 12 Abs 1 Satz 1 BSVG:** „für zwei aufeinanderfolgende Vorschreibezeiträume (§ 33 Abs. 1) unbeanstandet angenommen“.

Ergänzend gelesen (nicht gehasht): § 279 BSVG (keine Regel zu §§ 8 bis 12), § 262 Abs 6 (Beitragssatz der Weiterversicherten, nicht
hier).

## Rechtsprechung

VwGH „BSVG §9“: 0 Treffer in den Rechtssätzen (Entscheidungstexte nicht durchsucht); VwGH zu §§ 8, 10 bis 12 nicht abgefragt.
OGH nach Norm: nur zu § 12.
* OGH 12. 3. 1991, 10ObS40/91 (RS0083752): die Formalversicherung habe nach § 12 Abs 5 BSVG »die gleichen Rechtswirkungen wie die
  Pflichtversicherung«.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zu § 9 Abs 5:** 60 Versicherungsmonate befreien nach dem Wortlaut von der Frist („jederzeit geltend machen“). Ob sie auch die
Vorversicherung nach Abs 1 lit b ersetzen, sagt Abs 5 nicht; `pvBerechtigt` gibt dann offen aus. (`GSVG.Freiwillig.pvBerechtigt`
behandelt die 60 Monate bei gleichem Wortlaut als Ersatz.)

**Lesart zum Fristbeginn § 8 Abs 3:** Die Antragsfrist „beginnt mit dem auf den Tag … folgenden Tag“ und endet sechs Monate nach dem
Ereignistag (Monatsfrist).

**Abweichungen vom GSVG.** Die Frist zur Weiterversicherung in der Krankenversicherung läuft ab dem Ausscheiden, nicht ab einer
Verständigung (GSVG § 8 Abs 2). Die Selbstversicherung in der Unfallversicherung (§ 11) hat kein Gegenstück im GSVG-Modell. Die
Formalversicherung braucht zwei Vorschreibezeiträume (GSVG: drei bzw. sechs Monate). Zusatz- und Familienversicherung gibt es nicht.

## Befunde

* **Krankenversicherung weiterversichern (`kv_frist`):** Die sechs Monate laufen ab dem Ausscheiden.
* **Formalversicherung (`formal_nicht_bei_teilversicherung`):** Sie entsteht nicht für eine vermeintliche Teilversicherung nach § 4a.

## Annahmen

(1) Fristen nach `Grundlagen.Fristende`: ob ein Fristende an einem freien Tag rückt, ist offen. (2) „Versicherungsmonate“ sind
Eingaben.

## Mutationstest

`tools/mutiere.py`: Die Überlebenden sind vertauschte Argumente symmetrischer Funktionen (`frueherer`,
`hoeherversichert`, `wieVersichert`). Definitionen ohne Mutanten reichen an das GSVG weiter oder rechnen ein Datum, sie sind
an Beispielen geprüft.

## Nicht modelliert

@nicht-modelliert p8/abs2/satz2: Einleitung der lit a und b, deren Fristbeginn rechnet `kvFrist`
@nicht-modelliert p8/abs3/z3/satz2: Bedingungen und Fristbeginn aller drei Ziffern rechnen `fortsetzung` und `fortsetzungsFrist` (Schlussteil)
@nicht-modelliert p8/abs6/satz1: Einleitung der Aufzählung, die Fälle rechnen `endeAustritt` und `endeRueckstand`
@nicht-modelliert p9/abs1/satz1: Einleitung der Voraussetzungen, gerechnet in `pvBerechtigt`
@nicht-modelliert p9/abs9/satz1: Verweis auf § 110 zur Zählung der Versicherungsmonate, die Zahl ist Eingabe
@nicht-modelliert p9/abs9/satz2: Verweis auf § 231 ASVG und § 119 GSVG zur Zählung der Versicherungszeiten, Eingabe
@nicht-modelliert p10a/abs1: nur die Voraussetzungen sind gerechnet in `nachtraeglich`
@nicht-modelliert p11/abs1/satz1: Einleitung der Aufzählung, gerechnet in `uvSelbstBetreiber` und `uvSelbstMitarbeit`
@nicht-modelliert p11/abs3/satz1: Einleitung der Aufzählung, gerechnet in `endeUvSelbst`
@nicht-modelliert p12/abs2/satz1: Einleitung der Aufzählung, gerechnet in `endeFormal`
@nicht-modelliert p12/abs4/satz1: Einleitung der Aufzählung, gerechnet in `endeFormalFreiwillig`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 12 BSVG, OGH RS0083752 | `kv_frist`, `formal_nicht_bei_teilversicherung`, `uv_selbst_grenzen`

namespace AustrianLawLean.BSVG.Freiwillig

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.GSVG.BeginnEnde (monatsende naechsterErster spaeterer frueherer)

/-! ## § 8: Weiterversicherung in der Krankenversicherung -/

/-- § 8 Abs 1: aus der Pflichtversicherung ausgeschieden, Wohnsitz im Inland, nicht krankenpflichtversichert, 26 Wochen in zwölf
    Monaten (verlängert um die Zeiten der lit a bis c, Eingabe schon verlängert) oder sechs Wochen unmittelbar davor. Gleiche
    Voraussetzungen wie § 8 Abs 1 GSVG.
    @key p8/abs1/satz1, p8/abs1/satz2, p8/abs1/lita, p8/abs1/litb, p8/abs1/litc -/
def kvBerechtigt (ausgeschieden inlandWohnsitz kvPflicht : Bool) (wochenIn12 wochenUnmittelbarDavor : Nat) : Bool :=
  GSVG.Freiwillig.kvBerechtigt ausgeschieden inlandWohnsitz kvPflicht wochenIn12 wochenUnmittelbarDavor

/-- § 8 Abs 2: Sechs Monate ab dem Ausscheiden; fällt das Ausscheiden in eine Zeit nach lit a bis c, ab deren Ende
    (`sperrzeitEnde`); ist nach § 182 ein Bescheid zu erlassen, ab rechtskräftigem Abschluss. Treffen beide zusammen und
    ergeben sie Verschiedenes, offen.
    @key p8/abs2/satz1, p8/abs2/lita, p8/abs2/litb -/
def kvFrist (ausscheiden antrag : Datum) (sperrzeitEnde bescheidRechtskraft : Option Datum) : Wertung :=
  let ab (b : Datum) := rechtzeitigAvgOderArt5 (b.plusMonate 6) antrag
  match sperrzeitEnde, bescheidRechtskraft with
  | none, none => ab ausscheiden
  | some s, none => ab s
  | none, some r => ab r
  | some s, some r => if ab s = ab r then ab s else .offen

/-- § 8 Abs 3: Fortsetzung nach Tod, Scheidung oder Ausscheiden durch die genannte Person, wenn die Mindestdauer des Abs 1
    erreicht war, der Wohnsitz im Inland liegt und keine Krankenpflichtversicherung besteht. `berechtigtePerson`: überlebender
    Ehegatte oder Partner, überlebender Angehöriger nach § 78, früherer Ehegatte oder Partner, Angehöriger nach § 78 Abs 7.
    @key p8/abs3/satz1, p8/abs3/z1/satz1, p8/abs3/z1/lita, p8/abs3/z1/litb, p8/abs3/z2, p8/abs3/z3/satz1 -/
def fortsetzung (berechtigtePerson mindestdauer inlandWohnsitz kvPflicht : Bool) : Bool :=
  berechtigtePerson && mindestdauer && inlandWohnsitz && !kvPflicht

/-- § 8 Abs 3 Schlussteil: sechs Monate Antragsfrist ab Tod, Ausscheiden, Rechtskraft der Entscheidung oder Ende des
    Verlassenschaftsverfahrens. -/
def fortsetzungsFrist (ereignis antrag : Datum) : Wertung := rechtzeitigAvgOderArt5 (ereignis.plusMonate 6) antrag

/-- § 8 Abs 4: Die Weiterversicherung schließt unmittelbar an die Pflichtversicherung, in den Fällen des Abs 2 an das Ende der
    Zeit an: erster Tag.
    @key p8/abs4 -/
def beginnWeiterKv (ende : Datum) (sperrzeitEnde : Option Datum) : Datum :=
  match sperrzeitEnde with
  | some s => s.folgetag
  | none => ende.folgetag

/-- § 8 Abs 5 Satz 1: Wer nach Abs 1 oder 3 berechtigt war und binnen sechs Monaten nach dem Ausscheiden eine Pension beantragt
    hat, kann noch sechs Monate nach Ablehnung der Bescheinigung nach § 6 Abs 2 geltend machen.
    @key p8/abs5/satz1 -/
def nachAblehnung (berechtigtNachAbs1oder3 pensionBinnen6Monaten : Bool) (ablehnung antrag : Datum) : Wertung :=
  Wertung.und (.ofBool (berechtigtNachAbs1oder3 && pensionBinnen6Monaten)) (GSVG.Freiwillig.nachAblehnungFrist ablehnung antrag)

/-- § 8 Abs 5 Satz 2: Beginn dann am Tag nach der Zustellung des ablehnenden Bescheides.
    @key p8/abs5/satz2 -/
def beginnNachAblehnung (zustellung : Datum) : Datum := zustellung.folgetag

/-- § 8 Abs 6 Z 1: Ende durch Austritt am Ende des Monats der Erklärung.
    @key p8/abs6/z1 -/
def endeAustritt (erklaerung : Datum) : Datum := monatsende erklaerung

/-- § 8 Abs 6 Z 2: Sind Beiträge für zwei Monate ganz oder teilweise rückständig, endet sie mit dem Ende des zweiten Monats,
    frühestens mit dem Ablauf des ersten vollen Monats nach dem Antrag.
    @key p8/abs6/z2 -/
def endeRueckstand (zweiterRueckstandsmonat antrag : Datum) : Datum :=
  spaeterer (monatsende zweiterRueckstandsmonat) (monatsende (naechsterErster antrag))

/-! ## § 9: Weiterversicherung in der Pensionsversicherung -/

/-- § 9 Abs 1 und 2: ausgeschieden, zuletzt nach dem BSVG versichert, nicht pflichtversichert, keine eigene laufende Leistung; dazu
    zwölf Versicherungsmonate in 24 Monaten oder drei je Jahr in fünf Jahren, oder eine zuerkannte Leistung aus der Versicherung
    (nicht Hinterbliebenenpension). Sind nur die 60 Monate des Abs 5 erfüllt, offen.
    @key p9/abs1/lita, p9/abs1/litb, p9/abs1/s1, p9/abs2/satz1 -/
def pvBerechtigt (ausgeschieden zuletztBsvg pvPflicht eigeneLeistung : Bool) (v : GSVG.Freiwillig.PvVor) : Wertung :=
  if !(ausgeschieden && zuletztBsvg && !pvPflicht && !eigeneLeistung) then .nein
  else if decide (12 ≤ v.inLetzten24) || decide (3 ≤ v.kleinstesJahr) || v.hatteLeistung then .ja
  else if decide (60 ≤ v.gesamt) then .offen
  else .nein

/-- § 9 Abs 2 Satz 2 und § 10 Abs 1 Satz 2: bei Erfüllung in mehreren Pensionsversicherungen nur eine nach Wahl.
    @key p9/abs2/satz2, p10/abs1/satz2 -/
def nurEine (gewaehlt : Nat) : Bool := GSVG.Freiwillig.nurEine gewaehlt

/-- § 9 Abs 3 bis 5: bis zum Ende des sechsten folgenden Monats, bei Bescheid nach § 182 ab rechtskräftigem Abschluss; die
    Verlängerungen nach Abs 4 stecken in `ab`; mit 60 Versicherungsmonaten jederzeit. Gleiche Regel wie § 12 Abs 3 GSVG.
    @key p9/abs3/satz1, p9/abs3/satz2, p9/abs4/satz1, p9/abs4/lita, p9/abs4/litb, p9/abs4/litc, p9/abs4/litd, p9/abs5 -/
def pvFrist (ab antrag : Datum) (gesamtMonate : Nat) : Wertung := GSVG.Freiwillig.pvFrist ab antrag gesamtMonate

/-- § 9 Abs 6: gewählter Monatserster, spätestens der auf den Antrag folgende (§ 106 Abs 1 Z 3 und 4 nicht gelesen).
    @key p9/abs6/satz1, p9/abs6/satz2 -/
def beginnWeiterPvZulaessig (gewaehlt antrag : Datum) : Bool := GSVG.Freiwillig.beginnWeiterPvZulaessig gewaehlt antrag

/-- § 9 Abs 7: Austritt (Monatsende) oder mehr als sechs unbezahlte Monate in Folge (Ende des letzten bezahlten Monats).
    @key p9/abs7/satz1, p9/abs7/z1, p9/abs7/z2 -/
def endeWeiterPv (austritt : Option Datum) (unbezahlteMonate : Nat) (letzterBezahlter : Datum) : Option Datum :=
  GSVG.Freiwillig.endeWeiterPv austritt unbezahlteMonate letzterBezahlter

/-- § 9 Abs 8 und 8a: Witwen, Witwer und eingetragene Partner, die den Betrieb mindestens drei Jahre fortgeführt haben, rechnen die
    Ehezeit-Monate des Verstorbenen zur Vorversicherung nach Abs 5 hinzu.
    @key p9/abs8, p9/abs8a -/
def witwenMonate (eigene verstorbeneInEhe jahreFortgefuehrt : Nat) : Nat :=
  GSVG.Freiwillig.witwenMonate eigene verstorbeneInEhe jahreFortgefuehrt

/-! ## §§ 10, 10a: Höherversicherung und Bildungszeiten -/

/-- § 10 Abs 1 und 2: nur bei Pflicht- oder Weiterversicherung; bewirkt durch Zahlung des Beitrags.
    @key p10/abs1/satz1, p10/abs2 -/
def hoeherversichert (pflichtOderWeiter beitragGezahlt : Bool) : Bool :=
  GSVG.Freiwillig.hoeherversichert pflichtOderWeiter beitragGezahlt

/-- § 10a Abs 1 und 2 Satz 1: nachträgliche Selbstversicherung für Monate einer Bildungseinrichtung nach § 107 Abs 7 bei einem
    Träger mit mindestens einem Versicherungsmonat, Antrag bis zum Stichtag.
    @key p10a/abs2/satz1 -/
def nachtraeglich (bildungNach107Abs7 monatBeimTraeger : Bool) (antrag stichtag : Datum) : Bool :=
  GSVG.Freiwillig.nachtraeglich bildungNach107Abs7 monatBeimTraeger antrag stichtag

/-- § 10a Abs 2 Satz 2: Nach dem Stichtag können Beiträge noch entrichtet werden, wenn die Berechtigung danach in einem vorher
    eingeleiteten Verfahren festgestellt wird.
    @key p10a/abs2/satz2 -/
def beitragNachStichtag (verfahrenVorStichtag nachStichtagFestgestellt : Bool) : Bool :=
  verfahrenVorStichtag && nachStichtagFestgestellt

/-- § 10a Abs 3: höchstens die in § 107 Abs 7 angegebenen Monate (`hoechst` Eingabe, nicht gelesen).
    @key p10a/abs3 -/
def dauerZulaessig (monate hoechst : Nat) : Bool := decide (monate ≤ hoechst)

/-! ## § 11: Selbstversicherung in der Unfallversicherung -/

/-- § 11 Abs 1 Z 1: selbständig Erwerbstätige in der Land- und Forstwirtschaft mit Betriebssitz im Inland können beitreten.
    @key p11/abs1/z1 -/
def uvSelbstBetreiber (selbstaendigLuf sitzInland : Bool) : Bool := selbstaendigLuf && sitzInland

/-- § 11 Abs 1a: Lebensgefährten sind während der Lebensgemeinschaft den Personen nach Z 2 gleichgestellt: mit dem Betriebsführer
    oder dessen Kind, oder mit einer anderen nach § 3 Abs 1 Z 2 versicherten Person außer Geschwistern bei Hausgemeinschaft mit
    dem Betriebsführer.
    @key p11/abs1a/satz1, p11/abs1a/z1, p11/abs1a/z2 -/
def lebensgefaehrte (laeuft mitFuehrerOderKind mitAndererVersicherter geschwister hausgemeinschaft : Bool) : Bool :=
  laeuft && (mitFuehrerOderKind || (mitAndererVersicherter && !geschwister && hausgemeinschaft))

/-- § 11 Abs 1 Z 2: unentgeltlich im Betrieb tätige Personen mit Zustimmung einer nach Z 1 oder § 3 unfallversicherten Person:
    Verwandte der lit a, Personen mit Leistungsanspruch nach § 78 Abs 2 Z 6, Abs 6a, 6b oder 7 (lit b) oder Gleichgestellte.
    @key p11/abs1/z2/satz1, p11/abs1/z2/lita, p11/abs1/z2/litb -/
def uvSelbstMitarbeit (zustimmung unentgeltlich verwandtLitA anspruchLitB gleichgestellt : Bool) : Bool :=
  zustimmung && unentgeltlich && (verwandtLitA || anspruchLitB || gleichgestellt)

/-- § 11 Abs 2: Beginn am Tag nach dem Beitritt.
    @key p11/abs2 -/
def beginnUvSelbst (beitritt : Datum) : Datum := beitritt.folgetag

/-- § 11 Abs 3: Ende mit dem Wegfall der Voraussetzungen, dem Tag des Austritts oder, wenn der fällige Beitrag nicht binnen einem
    Monat nach schriftlicher Mahnung bezahlt ist, mit dem Ende des zuletzt bezahlten Monats.
    @key p11/abs3/z1, p11/abs3/z2, p11/abs3/z3 -/
def endeUvSelbst (wegfall austritt : Option Datum) (mahnung : Option Datum) (bezahlt : Option Datum) (letzterBezahlter : Datum) :
    Option Datum :=
  match wegfall, austritt with
  | some w, some a => some (frueherer w a)
  | some w, none => some w
  | none, some a => some a
  | none, none =>
      match mahnung with
      | none => none
      | some m =>
          match bezahlt with
          | some z => if Datum.le z (m.plusMonate 1) then none else some (monatsende letzterBezahlter)
          | none => some (monatsende letzterBezahlter)

/-! ## § 12: Formalversicherung -/

/-- § 12 Abs 1: Für eine nicht Versicherungspflichtige, deren vorbehaltlose, nicht vorsätzlich unrichtige Anmeldung der Träger für
    bestehend hielt und die Beiträge für zwei aufeinanderfolgende Vorschreibezeiträume unbeanstandet annahm, besteht ab dem
    ersten Beitragsmonat die Formalversicherung; nicht für vermeintliche Teilversicherung nach § 4a; in der Pensionsversicherung
    bleiben die Ausnahmegründe des § 5. Für die Unfallversicherung gilt dasselbe wie für `.kranken` (der Zweig kennt nur
    Kranken- und Pensionsversicherung).
    @key p12/abs1/satz1, p12/abs1/satz2, p12/abs1/satz3 -/
def formalversicherung (z : Pflicht.Zweig) (pflichtig anmeldungGutglaeubig zweiZeitraeume teilNach4a ausnahmeP5 : Bool) : Bool :=
  !pflichtig && anmeldungGutglaeubig && zweiZeitraeume && !teilNach4a &&
    (match z with
     | .kranken => true
     | .pension => !ausnahmeP5)

/-- § 12 Abs 3: Abs 1 gilt entsprechend für den Antrag eines vermeintlich Versicherungsberechtigten auf Weiter- oder
    Selbstversicherung.
    @key p12/abs3 -/
def formalFreiwillig (vermeintlichBerechtigt antrag zweiZeitraeume : Bool) : Bool :=
  vermeintlichBerechtigt && antrag && zweiZeitraeume

/-- § 12 Abs 2: Ende der Formalversicherung nach Abs 1: Kranken- und Unfallversicherung mit der Zustellung des
    Ausscheidensbescheides; Pensionsversicherung mit dem folgenden Monatsletzten, spätestens am Tag vor dem Stichtag.
    @key p12/abs2/z1, p12/abs2/z2 -/
def endeFormal (pension : Bool) (zustellung : Datum) (stichtag : Option Datum) : Datum :=
  if !pension then zustellung
  else
    let e := monatsende zustellung.folgetag
    match stichtag with
    | none => e
    | some s => frueherer e s.vortag

/-- § 12 Abs 4: Ende der Formalversicherung nach Abs 3; `frueher`: Ende nach § 8 Abs 6 oder § 11 Abs 3 (Kranken, Unfall) bzw. § 9
    Abs 7 (Pension).
    @key p12/abs4/z1, p12/abs4/z2 -/
def endeFormalFreiwillig (pension : Bool) (zustellung : Datum) (frueher : Option Datum) : Datum :=
  let e := if pension then monatsende zustellung.folgetag else zustellung
  match frueher with
  | none => e
  | some f => frueherer f e

/-- § 12 Abs 5: Die Formalversicherung wirkt wie die Pflichtversicherung bzw. die freiwillige Versicherung.
    @key p12/abs5 -/
def wieVersichert (versichert formal : Bool) : Bool := GSVG.Freiwillig.wieVersichert versichert formal

/-! ## Sätze -/

/-- Befund: Sechs Monate ab dem Ausscheiden: am letzten Tag ja, einen Werktag danach nein. -/
theorem kv_frist :
    kvFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ none none = .ja ∧ kvFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ none none = .nein := by
  decide +kernel

/-- Befund: Für eine vermeintliche Teilversicherung nach § 4a entsteht nie eine Formalversicherung. -/
theorem formal_nicht_bei_teilversicherung (z : Pflicht.Zweig) (a b c d : Bool) :
    formalversicherung z a b c true d = false := by
  cases z <;> simp [formalversicherung]

/-- Befund: Der Beitritt zur Unfallversicherung braucht den Sitz im Inland. -/
theorem uv_selbst_grenzen :
    uvSelbstBetreiber true true = true ∧ uvSelbstBetreiber true false = false ∧ uvSelbstBetreiber false true = false := by
  decide

/-! ## Beispiele -/

example : kvBerechtigt true true false 26 0 = true ∧ kvBerechtigt true true false 25 6 = true ∧
    kvBerechtigt true true false 25 5 = false ∧ kvBerechtigt true true true 52 6 = false := by decide

example : kvFrist ⟨2026, 3, 10⟩ ⟨2026, 10, 9⟩ (some ⟨2026, 4, 10⟩) none = .ja ∧
    kvFrist ⟨2026, 3, 10⟩ ⟨2026, 11, 10⟩ none (some ⟨2026, 5, 10⟩) = .ja ∧
    kvFrist ⟨2026, 3, 10⟩ ⟨2026, 10, 13⟩ (some ⟨2026, 4, 10⟩) (some ⟨2026, 5, 10⟩) = .offen ∧
    kvFrist ⟨2026, 3, 10⟩ ⟨2026, 10, 9⟩ (some ⟨2026, 4, 10⟩) (some ⟨2026, 5, 10⟩) = .ja := by decide +kernel

example : fortsetzung true true true false = true ∧ fortsetzung false true true false = false ∧
    fortsetzung true false true false = false ∧ fortsetzung true true false false = false ∧
    fortsetzung true true true true = false := by decide

example : fortsetzungsFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = .ja ∧ fortsetzungsFrist ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ = .nein := by
  decide +kernel

example : beginnWeiterKv ⟨2026, 3, 31⟩ none = ⟨2026, 4, 1⟩ ∧ beginnWeiterKv ⟨2026, 3, 31⟩ (some ⟨2026, 5, 15⟩) = ⟨2026, 5, 16⟩ ∧
    beginnNachAblehnung ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ ∧ endeAustritt ⟨2026, 2, 5⟩ = ⟨2026, 2, 28⟩ := by decide

example : nachAblehnung true true ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = .ja ∧ nachAblehnung false true ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = .nein ∧
    nachAblehnung true false ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ = .nein ∧ nachAblehnung true true ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ = .nein := by
  decide +kernel

example : endeRueckstand ⟨2026, 8, 1⟩ ⟨2026, 3, 10⟩ = ⟨2026, 8, 31⟩ ∧ endeRueckstand ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ = ⟨2026, 4, 30⟩ := by
  decide

example : pvBerechtigt true true false false ⟨12, 0, false, 0⟩ = .ja ∧ pvBerechtigt true true false false ⟨11, 3, false, 0⟩ = .ja ∧
    pvBerechtigt true true false false ⟨11, 2, true, 0⟩ = .ja ∧ pvBerechtigt true true false false ⟨11, 2, false, 59⟩ = .nein ∧
    pvBerechtigt true true false false ⟨11, 2, false, 60⟩ = .offen ∧ pvBerechtigt false true false false ⟨12, 3, true, 60⟩ = .nein ∧
    pvBerechtigt true false false false ⟨12, 3, true, 60⟩ = .nein ∧ pvBerechtigt true true true false ⟨12, 3, true, 60⟩ = .nein ∧
    pvBerechtigt true true false true ⟨12, 3, true, 60⟩ = .nein := by decide

example : pvFrist ⟨2026, 3, 31⟩ ⟨2026, 9, 30⟩ 24 = .ja ∧ pvFrist ⟨2026, 3, 31⟩ ⟨2026, 10, 1⟩ 24 = .nein ∧
    pvFrist ⟨2026, 3, 31⟩ ⟨2029, 1, 1⟩ 60 = .ja := by decide +kernel

example : nurEine 1 = true ∧ nurEine 2 = false ∧ beginnWeiterPvZulaessig ⟨2026, 4, 1⟩ ⟨2026, 3, 10⟩ = true ∧
    beginnWeiterPvZulaessig ⟨2026, 5, 1⟩ ⟨2026, 3, 10⟩ = false ∧ endeWeiterPv none 6 ⟨2026, 3, 1⟩ = none ∧
    endeWeiterPv none 7 ⟨2026, 3, 1⟩ = some ⟨2026, 3, 31⟩ ∧ endeWeiterPv (some ⟨2026, 5, 10⟩) 0 ⟨2026, 3, 1⟩ = some ⟨2026, 5, 31⟩ ∧
    witwenMonate 20 30 3 = 50 ∧ witwenMonate 20 30 2 = 20 := by decide

example : hoeherversichert true true = true ∧ hoeherversichert false true = false ∧ hoeherversichert true false = false ∧
    nachtraeglich true true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ nachtraeglich true true ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = false ∧
    beitragNachStichtag true true = true ∧ beitragNachStichtag false true = false ∧ beitragNachStichtag true false = false ∧
    dauerZulaessig 24 24 = true ∧ dauerZulaessig 25 24 = false := by decide

example : lebensgefaehrte true true false false false = true ∧ lebensgefaehrte false true false false false = false ∧
    lebensgefaehrte true false true false true = true ∧ lebensgefaehrte true false true true true = false ∧
    lebensgefaehrte true false true false false = false ∧ lebensgefaehrte true false false false true = false ∧
    uvSelbstMitarbeit true true true false false = true ∧ uvSelbstMitarbeit true true false true false = true ∧
    uvSelbstMitarbeit true true false false true = true ∧ uvSelbstMitarbeit true true false false false = false ∧
    uvSelbstMitarbeit false true true false false = false ∧ uvSelbstMitarbeit true false true false false = false ∧
    beginnUvSelbst ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ := by decide

example : endeUvSelbst (some ⟨2026, 3, 1⟩) (some ⟨2026, 4, 1⟩) none none ⟨2026, 1, 1⟩ = some ⟨2026, 3, 1⟩ ∧
    endeUvSelbst (some ⟨2026, 3, 1⟩) none none none ⟨2026, 1, 1⟩ = some ⟨2026, 3, 1⟩ ∧
    endeUvSelbst none (some ⟨2026, 4, 1⟩) none none ⟨2026, 1, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    endeUvSelbst none none none none ⟨2026, 1, 1⟩ = none ∧
    endeUvSelbst none none (some ⟨2026, 3, 10⟩) (some ⟨2026, 4, 10⟩) ⟨2026, 1, 5⟩ = none ∧
    endeUvSelbst none none (some ⟨2026, 3, 10⟩) (some ⟨2026, 4, 11⟩) ⟨2026, 1, 5⟩ = some ⟨2026, 1, 31⟩ ∧
    endeUvSelbst none none (some ⟨2026, 3, 10⟩) none ⟨2026, 1, 5⟩ = some ⟨2026, 1, 31⟩ := by decide

example : formalversicherung .kranken false true true false true = true ∧ formalversicherung .pension false true true false true = false ∧
    formalversicherung .pension false true true false false = true ∧ formalversicherung .kranken true true true false false = false ∧
    formalversicherung .kranken false false true false false = false ∧ formalversicherung .kranken false true false false false = false ∧
    formalFreiwillig true true true = true ∧ formalFreiwillig false true true = false ∧ formalFreiwillig true false true = false ∧
    formalFreiwillig true true false = false := by decide

example : endeFormal false ⟨2026, 3, 10⟩ none = ⟨2026, 3, 10⟩ ∧ endeFormal true ⟨2026, 3, 10⟩ none = ⟨2026, 3, 31⟩ ∧
    endeFormal true ⟨2026, 3, 31⟩ none = ⟨2026, 4, 30⟩ ∧ endeFormal true ⟨2026, 3, 10⟩ (some ⟨2026, 3, 21⟩) = ⟨2026, 3, 20⟩ ∧
    endeFormalFreiwillig false ⟨2026, 3, 10⟩ none = ⟨2026, 3, 10⟩ ∧ endeFormalFreiwillig true ⟨2026, 3, 10⟩ none = ⟨2026, 3, 31⟩ ∧
    endeFormalFreiwillig false ⟨2026, 3, 10⟩ (some ⟨2026, 3, 5⟩) = ⟨2026, 3, 5⟩ ∧
    endeFormalFreiwillig true ⟨2026, 3, 10⟩ (some ⟨2026, 5, 31⟩) = ⟨2026, 3, 31⟩ ∧ wieVersichert false true = true ∧
    wieVersichert false false = false := by decide

end AustrianLawLean.BSVG.Freiwillig
