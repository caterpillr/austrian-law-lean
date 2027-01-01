import AustrianLawLean.GSVG.KvGeld
import AustrianLawLean.BSVG.KvAnspruch

/-!
# BSVG: Leistungen aus der Mutterschaft, Betriebshilfe, Wochengeld und Betriebszuschuss (§§ 97 bis 99b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 97 (`NOR40264418`),
§ 98 (`NOR40283210`), § 99 (`NOR40283212`), § 99b (`NOR40211463`). Vorfassung bis 31. Dezember 2026: § 98
(`NOR40241537`, `historisch`).

Ergänzend gelesen: § 425 BSVG, BGBl. II Nr. 386/2026 (Wochengeld 2027 74,63 €), § 102a und § 102c GSVG.

## Fassungen (BGBl. I Nr. 147/2026)

§ 98 Abs 3 und Abs 5 Satz 3 und 4 sowie § 99 gelten für Versicherungsfälle der Mutterschaft, die ab dem 1. Mai 2027
eintreten (§ 425 Abs 2). Vorher: Auszahlung in bis zu drei Teilbeträgen, kein Betriebszuschuss. Der Betrag des
Wochengeldes gilt ab 1. Jänner 2027 für alle Fälle.

Zitate:
* **§ 97 Abs 3 BSVG:** „vor dem Ablauf des 302. Tages nach der Auflösung der Ehe“.
* **§ 98 Abs 1 BSVG:** „für die Dauer der letzten acht Wochen vor der Entbindung“.
* **§ 98 Abs 6 BSVG:** „spätestens am Beginn des dritten Monates vor der voraussichtlichen Entbindung“.
* **§ 99 Abs 1 BSVG:** „während der letzten 40 Wochen vor dem Tag der voraussichtlichen Entbindung“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Abweichungen vom GSVG

Die Hilfe im Betrieb entfällt nur wegen der örtlichen Lage (nicht wegen der Berechtigung oder eines Ruhens). Kein Fall
der Ruhendmeldung mit Vorversicherung. Beim Betriebszuschuss zählen nur Zeiten nach dem BSVG, nicht das FSVG.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: Justiz `BSVG §98` 0 Treffer in den Rechtssätzen; VwGH `§98`, `§99` je 0 Treffer. §§ 97 und
99b nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* Die Frist nach der Entbindung ist acht Wochen, nach Frühgeburt, Mehrlingen oder Kaiserschnitt zwölf
  (`bsvg_mutterschaft_frist`).
* Den Betriebszuschuss von 550 Euro gibt es nur für Fälle ab dem 1. Mai 2027 (`bsvg_betriebszuschuss_grenze`).

## Annahmen

* „vor dem Ablauf des 302. Tages“ schließt den 302. Tag ein.
* Die vorgezogene Frist, die Ausgaben zur ständigen Hilfe (vier Tage oder 20 Stunden) und die Meldefrist rechnen wie im GSVG
  (`GSVG.KvGeld`), der Wortlaut ist gleich.

## Nicht modelliert

@nicht-modelliert p98/abs2/satz1: Betriebshelfer nach Verfügbarkeit geeigneter Personen, Organisation
@nicht-modelliert p98/abs2/satz2: Aufgaben des Betriebshelfers (unaufschiebbare Arbeiten); keine Folge für den Anspruch
@nicht-modelliert p98/abs3/satz2: Begriffseinleitung der ständigen Tätigkeit; die lit rechnet `staendig`
@nicht-modelliert p98/abs3/s1: Schlussteil zu lit a und b
@nicht-modelliert p98/abs6/satz2: Aufhebungsanmerkungen
@nicht-modelliert p99/abs4: Anweisung mit der letzten Monatsauszahlung
@nicht-modelliert p99b/t1: Beitrag des Familienlastenausgleichsfonds an die SVS, Finanzierung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97 bis 99b BSVG, BGBl. I Nr. 147/2026 | `bsvg_mutterschaft_frist`, `bsvg_betriebszuschuss_grenze`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.KvMutterschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 97: Versicherungsfall und Leistungen -/

/-- § 97 Abs 1: Der Fall umfasst die Schwangerschaft ab dem Eintritt (§ 76 Z 2), die Entbindung und die Folgen, soweit
    sie nicht als Krankheit anzusehen sind.
    @key p97/abs1 -/
def umfasst (abEintritt entbindungOderFolge folgeIstKrankheit : Wertung) : Wertung :=
  oder abEintritt (und entbindungOderFolge (nicht folgeIstKrankheit))

/-- § 97 Abs 2: Die Leistungen der Abs 4 bis 7 gebühren auch den Angehörigen nach § 78 Abs 2 und den von der Satzung
    Gleichgestellten.
    @key p97/abs2 -/
def leistungenAbs4bis7 (versichert angehoerigNach78Abs2 satzungsangehoerig : Wertung) : Wertung :=
  oder versichert (oder angehoerigNach78Abs2 satzungsangehoerig)

/-- § 97 Abs 3: Für die Ehegattin auch nach Auflösung der Ehe (Tod, Aufhebung, Scheidung), wenn die Entbindung vor Ablauf
    des 302. Tages danach stattfindet.
    @key p97/abs3 -/
def nachAufloesung (aufloesung entbindung : Datum) : Bool := entbindung.le (aufloesung.plusTage 302)

/-- § 97 Abs 3a: Hebammenbeistand auch nach Fehlgeburt nach Vollendung der 18. Schwangerschaftswoche (`wochen` vollendete
    Wochen).
    @key p97/abs3a -/
def hebammeNachFehlgeburt (wochen : Nat) : Bool := GSVG.KvGeld.hebammeNachFehlgeburt wochen

/-- § 97 Abs 4 und 5: ärztlicher, Hebammen- und Pflegebeistand wie §§ 84, 85, 88, Heilmittel und Heilbehelfe wie §§ 86 bis
    88; ein Kostenanteil fällt nicht an (§ 80 Abs 3 lit a).
    @key p97/abs4
    @key p97/abs5 -/
def kostenanteilBeiMutterschaft : Nat := 0

/-- § 97 Abs 6: Behelfe zur Mutter- und Säuglingspflege ‚können‘ freiwillig beigestellt werden.
    @key p97/abs6 -/
def pflegebehelfe : Wertung := offen

/-- § 97 Abs 7 Satz 1: Pflege in der Anstalt für die Entbindung längstens zehn Tage.
    @key p97/abs7/satz1 -/
def entbindungstage (tage : Nat) : Nat := GSVG.KvGeld.entbindungstage tage

/-- § 97 Abs 7 Satz 2: Beförderung, wenn Zustand der Wöchnerin oder Entfernung sie erfordern.
    @key p97/abs7/satz2 -/
def transportZurEntbindung (zustandErfordert entfernungErfordert : Wertung) : Wertung := oder zustandErfordert entfernungErfordert

/-- § 97 Abs 8: Betriebshilfe oder Wochengeld nur für Frauen, die auf Grund einer Erwerbstätigkeit nach dem BSVG in der
    Krankenversicherung pflichtversichert sind.
    @key p97/abs8 -/
def anspruchsberechtigtNachAbs8 (weiblich pflichtversichertAusErwerb : Wertung) : Wertung :=
  und weiblich pflichtversichertAusErwerb

theorem bsvg_mutterschaft_leistungen :
    umfasst ja nein ja = ja ∧ umfasst nein ja ja = nein ∧ umfasst nein ja nein = ja ∧
    leistungenAbs4bis7 nein ja nein = ja ∧ leistungenAbs4bis7 nein nein ja = ja ∧ leistungenAbs4bis7 nein nein nein = nein ∧
    nachAufloesung ⟨2027, 1, 1⟩ ⟨2027, 10, 30⟩ = true ∧ nachAufloesung ⟨2027, 1, 1⟩ ⟨2027, 10, 31⟩ = false ∧
    hebammeNachFehlgeburt 17 = false ∧ hebammeNachFehlgeburt 18 = true ∧ kostenanteilBeiMutterschaft = 0 ∧
    pflegebehelfe = offen ∧ entbindungstage 9 = 9 ∧ entbindungstage 11 = 10 ∧ transportZurEntbindung nein ja = ja ∧
    anspruchsberechtigtNachAbs8 ja ja = ja ∧ anspruchsberechtigtNachAbs8 ja nein = nein ∧
    anspruchsberechtigtNachAbs8 nein ja = nein := by decide +kernel

/-! ## § 98: Betriebshilfe und Wochengeld -/

/-- § 98 Abs 1 Satz 1 bis 4: Beginn 8 Wochen vor der voraussichtlichen Entbindung (nach ärztlichem Zeugnis; kürzer oder
    länger bei früherer oder späterer Geburt), Ende 8 Wochen nach der Geburt, 12 nach Früh-, Mehrlings- oder
    Kaiserschnittgeburt; verlängert bis zum Ende eines fiktiven Beschäftigungsverbots. Ergebnis Beginn und letzter Tag.
    Gleich wie § 102a Abs 1 GSVG.
    @key p98/abs1/satz1
    @key p98/abs1/satz2
    @key p98/abs1/satz3
    @key p98/abs1/satz4 -/
def zeitraum (erwartet geburt : Datum) (fruehMehrlingKaiserschnitt : Bool) (verbotEnde : Option Datum) : Datum × Datum :=
  GSVG.KvGeld.zeitraum erwartet geburt fruehMehrlingKaiserschnitt verbotEnde

/-- § 98 Abs 1 Satz 5: Vor den acht Wochen gebührt die Leistung, solange ein fach- oder amtsärztliches Zeugnis die
    Gefährdung nachweist.
    @key p98/abs1/satz5 -/
def vorzeitig (gefaehrdungBezeugt : Wertung) : Wertung := GSVG.KvGeld.vorzeitig gefaehrdungBezeugt

theorem bsvg_mutterschaft_frist :
    zeitraum ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ false none = (⟨2027, 5, 6⟩, ⟨2027, 8, 26⟩) ∧
    zeitraum ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ true none = (⟨2027, 5, 6⟩, ⟨2027, 9, 23⟩) ∧
    zeitraum ⟨2027, 7, 1⟩ ⟨2027, 4, 1⟩ false none = (⟨2027, 4, 1⟩, ⟨2027, 5, 27⟩) ∧
    zeitraum ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ false (some ⟨2027, 9, 1⟩) = (⟨2027, 5, 6⟩, ⟨2027, 9, 1⟩) ∧ vorzeitig ja = ja ∧
    vorzeitig nein = nein := by decide +kernel

/-- § 98 Abs 3 Satz 2 lit a und b: ständig ist die Hilfe mit mindestens vier Tagen oder 20 Stunden in einer Woche, im
    Durchschnitt (lit b: bezogen auf einen Monat).
    @key p98/abs3/lita
    @key p98/abs3/litb -/
def staendig (tage stunden : Nat) : Bool := GSVG.KvGeld.staendig tage stunden

/-- § 98 Abs 3 Satz 1 und Abs 4 (mit § 97 Abs 8): Wochengeld, wenn die Frau anspruchsberechtigt ist, der Träger keine
    Arbeitskraft beistellt und eine geeignete Hilfe ständig eingesetzt wird; die Hilfe entfällt, wenn die örtliche Lage des
    Betriebes sie nicht zulässt.
    @key p98/abs3/satz1
    @key p98/abs4 -/
def taeglichesWochengeld (berechtigtNachAbs8 arbeitskraftBeigestellt geeigneteHilfeEingesetzt : Wertung) (tage stunden : Nat)
    (lageHindert : Wertung) : Wertung :=
  und berechtigtNachAbs8
    (GSVG.KvGeld.taeglichesWochengeld arbeitskraftBeigestellt geeigneteHilfeEingesetzt tage stunden lageHindert nein nein)

theorem bsvg_taegliches_wochengeld :
    taeglichesWochengeld ja nein ja 4 0 nein = ja ∧ taeglichesWochengeld ja nein ja 3 19 nein = nein ∧
    taeglichesWochengeld ja nein ja 0 20 nein = ja ∧ taeglichesWochengeld ja nein nein 4 0 nein = nein ∧
    taeglichesWochengeld ja nein nein 0 0 ja = ja ∧ taeglichesWochengeld ja ja ja 4 0 ja = nein ∧
    taeglichesWochengeld nein nein ja 4 0 nein = nein ∧ staendig 4 0 = true ∧ staendig 3 19 = false := by decide

/-- § 98 Abs 5 Satz 1 und 2: 72,18 € je Tag, ab 2027 mit dem Anpassungsfaktor: 74,63 € (Cent).
    @key p98/abs5/satz1
    @key p98/abs5/satz2 -/
def wochengeldTag (jahr : Nat) : Option Nat := GSVG.KvGeld.wochengeldTag jahr

theorem bsvg_wochengeld_betrag :
    wochengeldTag 2027 = some 7463 ∧ wochengeldTag 2026 = some 7218 ∧ wochengeldTag 2028 = none ∧
    (7218 * 1034) / 1000 = 7463 := by decide

/-- § 98 Abs 5 Satz 3 (ab Versicherungsfällen ab 1. Mai 2027): monatlich im Nachhinein; davor in bis zu drei
    Teilbeträgen.
    @key p98/abs5/satz3
    @key p425/abs2 -/
def auszahlung (mutterschaftsfall : Datum) : GSVG.KvGeld.Auszahlung := GSVG.KvGeld.auszahlung mutterschaftsfall

/-- § 98 Abs 5 Satz 4: Außer in den Fällen des Abs 4 setzt die Auszahlung die Bestätigung des Einsatzes einer Hilfe voraus.
    @key p98/abs5/satz4 -/
def auszahlungMoeglich (lageHindert einsatzBestaetigt : Wertung) : Wertung := oder lageHindert einsatzBestaetigt

/-- § 98 Abs 6 Satz 1: Die Schwangerschaft mit ärztlichem Zeugnis über den Termin spätestens am Beginn des dritten Monats
    vor der voraussichtlichen Entbindung melden. Ob das Fristende an einem freien Tag rückt, ist offen.
    @key p98/abs6/satz1 -/
def schwangerschaftGemeldet (erwartet meldung : Datum) : Wertung := GSVG.KvGeld.schwangerschaftGemeldet erwartet meldung

/-- § 98 Abs 9: Stirbt die Wöchnerin, gebührt die Leistung bis zum Ende der Dauer nach Abs 1 dem, der für das Kind sorgt.
    @key p98/abs9 -/
def empfaenger (gestorben : Bool) (tag leistungsEnde : Datum) : GSVG.KvGeld.Empfaenger :=
  GSVG.KvGeld.empfaenger gestorben tag leistungsEnde

theorem bsvg_auszahlung_und_meldung :
    auszahlung ⟨2027, 4, 30⟩ = .teilbetraege ∧ auszahlung ⟨2027, 5, 1⟩ = .monatlich ∧ auszahlungMoeglich nein ja = ja ∧
    auszahlungMoeglich nein nein = nein ∧ auszahlungMoeglich ja nein = ja ∧
    schwangerschaftGemeldet ⟨2027, 6, 26⟩ ⟨2027, 3, 26⟩ = ja ∧ schwangerschaftGemeldet ⟨2027, 6, 26⟩ ⟨2027, 3, 31⟩ = nein ∧
    empfaenger true ⟨2027, 7, 1⟩ ⟨2027, 8, 26⟩ = .unterhaltssorge ∧ empfaenger false ⟨2027, 7, 1⟩ ⟨2027, 8, 26⟩ = .woechnerin ∧
    empfaenger true ⟨2027, 8, 27⟩ ⟨2027, 8, 26⟩ = .keiner := by decide +kernel

/-! ## § 99: Betriebszuschuss -/

/-- § 99 Abs 1 bis 3 (Fälle ab 1. Mai 2027): 550 € für Bezieherinnen von Wochengeld, die in den letzten 40 Wochen vor dem
    voraussichtlichen Entbindungstag und während des ganzen Wochengeldbezugs durchgehend nach dem BSVG in der Kranken- und
    Pensionsversicherung pflichtversichert sind; eine rückwirkende Beendigung führt zum Verlust. Ab 2028 wird der Betrag
    angepasst (`none`).
    @key p99/abs1
    @key p99/abs2
    @key p99/abs3/satz1
    @key p99/abs3/satz2 -/
def betriebszuschuss (mutterschaftsfall : Datum) (bezugsjahr : Nat) (wochengeldBezogen durchgehendVersichert
    rueckwirkendBeendet : Wertung) : Option Nat :=
  GSVG.KvGeld.betriebszuschuss mutterschaftsfall bezugsjahr wochengeldBezogen durchgehendVersichert rueckwirkendBeendet

theorem bsvg_betriebszuschuss_grenze :
    betriebszuschuss ⟨2027, 4, 30⟩ 2027 ja ja nein = some 0 ∧ betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja ja nein = some 55000 ∧
    betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja ja ja = some 0 ∧ betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja nein nein = some 0 ∧
    betriebszuschuss ⟨2027, 5, 1⟩ 2027 nein ja nein = some 0 ∧ betriebszuschuss ⟨2027, 12, 1⟩ 2028 ja ja nein = none ∧
    betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja offen nein = none := by decide +kernel


end AustrianLawLean.BSVG.KvMutterschaft
