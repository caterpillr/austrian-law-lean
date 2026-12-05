import AustrianLawLean.ABGB.Miteigentum

/-!
# Dienstbarkeiten, Wohnungsrecht und Eigentumsfreiheitsklage (§§ 472, 482, 484, 485, 504, 520, 521, 523 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Dokumentnummern: § 472
(`NOR12018200`), § 482 (`NOR12018210`), § 484 (`NOR12018212`), § 485 (`NOR12018213`), § 504
(`NOR12018231`), § 520 (`NOR12018247`), § 521 (`NOR12018248`), § 523 (`NOR12018250`).

Zitate:
* **§ 472 ABGB:** „Durch das Recht der Dienstbarkeit wird ein Eigenthümer verbunden, zum Vortheile
  eines Andern in Rücksicht seiner Sache etwas zu dulden oder zu unterlassen. Es ist ein
  dingliches, gegen jeden Besitzer der dienstbaren Sache wirksames Recht.“
* **§ 482 ABGB:** „Alle Servituten kommen darin überein, daß der Besitzer der dienstbaren Sache in
  der Regel nicht verbunden ist, etwas zu thun; sondern nur einem Andern die Ausübung eines Rechtes
  zu gestatten, oder das zu unterlassen, was er als Eigenthümer sonst zu thun berechtiget wäre.“
* **§ 484 ABGB:** „Der Besitzer des herrschenden Gutes kann zwar sein Recht auf die ihm gefällige
  Art ausüben; doch dürfen Servituten nicht erweitert, sie müssen vielmehr, in so weit es ihre Natur
  und der Zweck der Bestellung gestattet, eingeschränkt werden.“
* **§ 485 ABGB, Satz 1:** „Keine Servitut läßt sich eigenmächtig von der dienstbaren Sache
  absondern, noch auf eine andere Sache oder Person übertragen.“
* **§ 504 ABGB:** „Die Servitut des Gebrauches besteht darin, daß jemand befugt ist, eine fremde
  Sache, ohne Verletzung der Substanz, bloß zu seinem Bedürfnisse zu benützen.“
* **§ 520 ABGB:** „In der Regel kann der Eigenthümer von dem Gebrauchsberechtigten oder
  Fruchtnießer nur bey einer sich äußernden Gefahr die Sicherstellung der Substanz verlangen. Wird
  sie nicht geleistet; so soll die Sache entweder dem Eigenthümer gegen eine billige Abfindung
  überlassen, oder nach Umständen in gerichtliche Verwaltung gegeben werden.“
* **§ 521 ABGB:** „Die Servitut der Wohnung ist das Recht, die bewohnbaren Theile eines Hauses zu
  seinem Bedürfnisse zu benützen. Sie ist also eine Servitut des Gebrauches von dem Wohngebäude.
  Werden aber jemanden alle bewohnbare Theile des Hauses, mit Schonung der Substanz, ohne
  Einschränkung zu genießen überlassen; so ist es eine Fruchtnießung des Wohngebäudes.“
* **§ 523 ABGB:** „In Ansehung der Servituten findet ein doppeltes Klagerecht Statt. Man kann gegen
  den Eigenthümer das Recht der Servitut behaupten; oder, der Eigenthümer kann sich über die
  Anmaßung einer Servitut beschweren. Im ersten Falle muß der Kläger die Erwerbung der Servitut oder
  wenigstens den Besitz derselben als eines dinglichen Rechtes; im zweyten Falle muß er die
  Anmaßung der Servitut in seiner Sache beweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* RS0101793 (ECLI:AT:OGH0002:1996:RS0101793, zuletzt 5 Ob 141/26k): „Die Feststellung des Bestehens
  einer Grunddienstbarkeit (auf Grund einer actio confessoria) kann nur einheitlich von allen
  Miteigentümern (des herrschenden Grundstücks) und gegen alle Miteigentümer (des dienenden
  Grundstücks) gemeinsam verlangt werden.“ Und: „dies gilt auch bei einer Klage auf Feststellung des
  Nichtbestehens einer Grunddienstbarkeit“. Im Modell: `feststellungsklageZulaessig`. Der
  Rechtssatz spricht von Grunddienstbarkeiten; die Übertragung auf Dienstbarkeiten insgesamt ist
  eine **Analogie**.

Abgefragt (Review 6. 12. 2026, Norm § 523 ABGB): Für die Abwehr gilt anderes als für die Feststellung.

* RS0012137 (ECLI:AT:OGH0002:1979:RS0012137, zuletzt 5 Ob 40/26g): „Die Negatorienklage kann auch vom
  Minderheitseigentümer (Wohnungseigentümer) nicht nur gegen einen Dritten, sondern auch gegenüber
  anderen Miteigentümern (Wohnungseigentümern) erhoben werden.“
* RS0013199 (zuletzt 5 Ob 40/26g): „Auch wenn keine Benützungsregelung vorliegt kann bei Störung des
  gemäß § 828 ABGB zustehenden Gebrauches der gestörte Miteigentümer im streitigen Verfahren sowohl
  die Beseitigung als auch die Unterlassung der widerrechtlichen Maßnahmen des anderen
  Miteigentümers verlangen.“
* RS0012112: Jeder Miteigentümer sei „berechtigt, eigenmächtige Eingriffe (auch eines anderen
  Miteigentümers) in das gemeinsame Eigentum mit der Eigentumsfreiheitsklage gegen der Störer -
  gerichtet auf Beseitigung und Wiederherstellung des vorigen Zustandes - abzuwehren“.

Im Modell: `Klageart`, `einzelneKlaegerLegitimiert`. Diese Rechtssätze handeln vom Miteigentum an
der Sache (Eigentumsfreiheitsklage, Besitzstörung im Gemeinschaftsgebrauch); dass sie auf die
Abwehr einer Überschreitung einer Dienstbarkeit durch den Berechtigten voll übertragbar sind, ist
eine **Analogie**.

Der Satz, dass die Dienstbarkeit der Wohnung aus dem Gebrauch und damit unter den Voraussetzungen
des § 521 abzugrenzen ist, steht im Wortlaut; die Zuordnung eines konkreten Vertrags zu Gebrauch oder
Fruchtgenuss ist Auslegung des Einzelfalls und hier Parameter.

## Spannungen

### Feststellung nur gemeinsam, Abwehr auch allein
**Art:** Höchstgericht

**Wortlaut:** § 523 ABGB: „Man kann gegen den Eigenthümer das Recht der Servitut behaupten; oder, der Eigenthümer kann sich über die Anmaßung einer Servitut beschweren.“ Der Wortlaut sagt nichts darüber, ob bei mehreren Miteigentümern jeder allein klagen darf (`NOR12018250`).

**Rechtsprechung:** OGH, RS0101793: Die Feststellung einer Grunddienstbarkeit „kann nur einheitlich von allen Miteigentümern (des herrschenden Grundstücks) und gegen alle Miteigentümer (des dienenden Grundstücks) gemeinsam verlangt werden“. Dagegen RS0012112 und RS0013199: Jeder Miteigentümer darf Beseitigung und Unterlassung eigenmächtiger oder widerrechtlicher Eingriffe allein verlangen.

**Modell:** `einzelneKlaegerLegitimiert` unterscheidet die Klagearten: `.feststellung` verlangt alle, `.unterlassungOderBeseitigung` nicht. Der Unterschied steht im Satz `einzelner_klaeger_legitimiert`.

## Befunde

* **Alle oder keiner, aber nur für die Feststellung (`miteigentuemer_allein_unzulaessig`):** Wer als
  einzelner Miteigentümer des herrschenden oder dienenden Grundstücks auf **Feststellung** klagt,
  hat nach RS0101793 keine zulässige Klage; nur die Gesamtheit kann klagen. Für Unterlassung und
  Beseitigung gilt das nicht: Dort klagt auch der einzelne Miteigentümer (`einzelner_klaeger_legitimiert`,
  RS0012137, RS0013199). Das passt zu § 828 ABGB in `ABGB/Miteigentum.lean`.
* **Wohnrecht oder Fruchtgenuss (`alle_teile_ohne_einschraenkung_ist_fruchtgenuss`):** Entscheidend
  ist, ob „alle bewohnbare Theile“ „ohne Einschränkung“ überlassen sind; dann ist es nach § 521 eine
  Fruchtnießung, sonst ein Wohnungsrecht als Gebrauchsrecht.
* **Beweislast beim Kläger (`beweislast_beim_klaeger`):** In beiden Klagen des § 523 beweist der
  Kläger: Der Berechtigte Erwerb oder Besitz, der Eigentümer die Anmaßung.

## Nicht modelliert

* Entstehung (Titel und Modus, Verbücherung im Grundbuch, Ersitzung), Erlöschen (§§ 524 ff),
  Fruchtgenuss und Gebrauchsrecht im Einzelnen (§§ 504 ff, § 509 siehe `ABGB/Schenkungsanrechnung.lean`),
  Servituten und Teilung (§ 844), persönliche und Grunddienstbarkeiten im Einzelnen, Reallasten.
* Die Höhe der Sicherstellung nach § 520, das Wohnungsrecht von Ehegatten (§ 758 ABGB, Vorausvermächtnis),
  Besitzstörung und Rechtsschutz, der Streitwert.
* Die Beweiswürdigung: Das Modell sagt, wer beweisen muss, nicht ob der Beweis gelingt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Dienstbarkeiten

/-- § 472 ABGB: Rechtsnatur eines Rechts an einer Sache. -/
inductive Rechtsnatur where
  | dinglich
  | schuldrechtlich
  deriving DecidableEq, Repr

/-- § 472 Satz 2 ABGB: Die Dienstbarkeit „ist ein dingliches, gegen jeden Besitzer der dienstbaren
    Sache wirksames Recht“. `some true` für ein dingliches Recht. Für ein bloß schuldrechtliches
    Recht sagt § 472 nichts (`none`); es wird nicht als „wirkt nicht“ ausgegeben. -/
def wirktGegenJedenBesitzer : Rechtsnatur → Option Bool
  | .dinglich => some true
  | .schuldrechtlich => none

/-- § 482 ABGB: Was der Besitzer der dienstbaren Sache schuldet. -/
inductive Verpflichtung where
  /-- „einem Andern die Ausübung eines Rechtes zu gestatten“. -/
  | gestattenDerAusuebung
  /-- „das zu unterlassen, was er als Eigenthümer sonst zu thun berechtiget wäre“. -/
  | unterlassen
  /-- „etwas zu thun“: nur „in der Regel“ nicht, also nur bei besonderer Vereinbarung. -/
  | etwasTun
  deriving DecidableEq, Repr

/-- Ob eine Verpflichtung zum Regelinhalt gehört oder nur ausnahmsweise. -/
inductive Regel where
  | regelinhalt
  | nurAusnahmsweise
  deriving DecidableEq, Repr

/-- § 482 ABGB: Dulden und Unterlassen sind der Regelinhalt, ein Tun nur ausnahmsweise (durch
    besondere Vereinbarung). -/
def regelinhalt : Verpflichtung → Regel
  | .gestattenDerAusuebung => .regelinhalt
  | .unterlassen => .regelinhalt
  | .etwasTun => .nurAusnahmsweise

/-- § 484 ABGB: Die Servitut darf nicht erweitert werden. `bestellt` ist der Umfang nach Titel und
    Zweck der Bestellung, `genutzt` der tatsächlich ausgeübte (jeweils in einer vom Aufrufer
    gewählten Maßeinheit, etwa Fahrten pro Jahr). Zulässig ist die Ausübung nur innerhalb des
    Bestellten. -/
def ausuebungZulaessig (bestellt genutzt : Nat) : Bool :=
  decide (genutzt ≤ bestellt)

/-- § 485 Satz 1 ABGB: Eine eigenmächtige Absonderung oder Übertragung ist unzulässig
    (`some false`). Ist sie nicht eigenmächtig (etwa mit Zustimmung des Eigentümers), sagt § 485
    Satz 1 nichts (`none`). -/
def eigenmaechtigeUebertragung (eigenmaechtig : Bool) : Option Bool :=
  if eigenmaechtig then some false else none

/-- § 521 ABGB: Art des Wohnrechts. -/
inductive Wohnrecht where
  /-- Servitut der Wohnung: ein Gebrauchsrecht an den bewohnbaren Teilen „zu seinem Bedürfnisse“
      (§ 521 Satz 1 und 2, § 504). -/
  | wohnungsrecht
  /-- „Fruchtnießung des Wohngebäudes“ (§ 521 Satz 3). -/
  | fruchtgenuss
  deriving DecidableEq, Repr

/-- § 521 ABGB: Sind jemandem „alle bewohnbare Theile des Hauses, mit Schonung der Substanz, ohne
    Einschränkung zu genießen“ überlassen, ist es ein Fruchtgenuss; sonst ein Wohnungsrecht. -/
def wohnrechtArt (alleBewohnbarenTeile ohneEinschraenkung : Bool) : Wohnrecht :=
  if alleBewohnbarenTeile && ohneEinschraenkung then .fruchtgenuss else .wohnungsrecht

/-- § 504 ABGB: Der Gebrauchsberechtigte darf die Sache nur „ohne Verletzung der Substanz, bloß
    zu seinem Bedürfnisse“ benützen. -/
def gebrauchZulaessig (verletztSubstanz ueberBeduerfnis : Bool) : Bool :=
  !verletztSubstanz && !ueberBeduerfnis

/-- § 520 Satz 1 ABGB: Der Eigentümer kann „in der Regel“ nur bei sich äußernder Gefahr
    Sicherstellung der Substanz verlangen. Das Wort „Regel“ lässt Ausnahmen offen (Parameter
    `abweichendVereinbart`). -/
def sicherstellungVerlangbar (gefahrAeussertSich abweichendVereinbart : Bool) : Bool :=
  gefahrAeussertSich || abweichendVereinbart

/-- § 523 ABGB: Die beiden Klagen. -/
inductive Klage where
  /-- „gegen den Eigenthümer das Recht der Servitut behaupten“ (Servitutsklage, actio
      confessoria): Kläger ist der Berechtigte. -/
  | servitutBehaupten
  /-- „der Eigenthümer kann sich über die Anmaßung einer Servitut beschweren“
      (Eigentumsfreiheitsklage, actio negatoria): Kläger ist der Eigentümer. -/
  | anmassungBeschweren
  deriving DecidableEq, Repr

/-- Was bewiesen werden muss (§ 523 Satz 3). -/
inductive Beweisthema where
  /-- „die Erwerbung der Servitut oder wenigstens den Besitz derselben als eines dinglichen
      Rechtes“. -/
  | erwerbOderBesitzDesDinglichenRechts
  /-- „die Anmaßung der Servitut in seiner Sache“. -/
  | anmassungInSeinerSache
  deriving DecidableEq, Repr

/-- Parteien. -/
inductive Partei where
  | klaeger
  | beklagter
  deriving DecidableEq, Repr

/-- § 523 Satz 3 ABGB: Was der Kläger je nach Klage beweisen muss. -/
def beweisthema : Klage → Beweisthema
  | .servitutBehaupten => .erwerbOderBesitzDesDinglichenRechts
  | .anmassungBeschweren => .anmassungInSeinerSache

/-- § 523 Satz 3 ABGB: Es beweist stets der Kläger. -/
def traegtBeweis (_ : Klage) : Partei := .klaeger

/-- RS0101793: Die Feststellungsklage in Servitutssachen kann „nur einheitlich von allen
    Miteigentümern“ des herrschenden Grundstücks „und gegen alle Miteigentümer“ des dienenden
    verlangt werden; `alleKlaeger` und `alleBeklagt` sagen, ob das der Fall ist. -/
def feststellungsklageZulaessig (alleKlaeger alleBeklagt : Bool) : Bool :=
  alleKlaeger && alleBeklagt

/-- Die Klagearten, bei denen die Rechtsprechung die Klagebefugnis mehrerer Miteigentümer
    unterschiedlich beurteilt. -/
inductive Klageart where
  /-- Feststellung des (Nicht-)Bestehens der Dienstbarkeit (RS0101793). -/
  | feststellung
  /-- Abwehr einer Störung durch Unterlassung oder Beseitigung (RS0012112, RS0013199). -/
  | unterlassungOderBeseitigung
  deriving DecidableEq, Repr

/-- Darf ein einzelner Miteigentümer (ohne die übrigen) klagen? Nur die Frage der
    Klagebefugnis; ob die Klage in der Sache Erfolg hat, sagt das Modell nicht. -/
def einzelneKlaegerLegitimiert : Klageart → Bool
  | .feststellung => false
  | .unterlassungOderBeseitigung => true

/-! ### Sätze -/

/-- RS0101793 gegen RS0012112 und RS0013199: Die Feststellung braucht alle Kläger, Unterlassung
    und Beseitigung nicht. -/
theorem einzelner_klaeger_legitimiert :
    einzelneKlaegerLegitimiert .feststellung = false ∧
    einzelneKlaegerLegitimiert .unterlassungOderBeseitigung = true := by decide

/-- § 523 ABGB: In beiden Klagen trägt der Kläger die Beweislast, und die Beweisthemen
    unterscheiden sich. -/
theorem beweislast_beim_klaeger (k : Klage) : traegtBeweis k = .klaeger := rfl

theorem beweisthemen_verschieden :
    beweisthema .servitutBehaupten ≠ beweisthema .anmassungBeschweren := by decide

/-- § 521 ABGB: Nur wenn alle bewohnbaren Teile ohne Einschränkung überlassen sind, ist es ein
    Fruchtgenuss. -/
theorem alle_teile_ohne_einschraenkung_ist_fruchtgenuss (a b : Bool) :
    wohnrechtArt a b = .fruchtgenuss ↔ (a = true ∧ b = true) := by
  cases a <;> cases b <;> simp [wohnrechtArt]

/-- RS0101793: Klagt auf Feststellung nur ein Teil der Miteigentümer oder wird nur ein Teil
    verklagt, ist die Klage nicht zulässig. -/
theorem miteigentuemer_allein_unzulaessig (a b : Bool) (h : a = false ∨ b = false) :
    feststellungsklageZulaessig a b = false := by
  rcases h with h | h <;> simp [feststellungsklageZulaessig, h]

/-- § 484 ABGB: Wird weniger ausgeübt als bestellt, bleibt es zulässig (Monotonie nach unten). -/
theorem weniger_nutzen_bleibt_zulaessig (b g g' : Nat) (h : ausuebungZulaessig b g = true)
    (hg : g' ≤ g) : ausuebungZulaessig b g' = true := by
  simp only [ausuebungZulaessig, decide_eq_true_eq] at h ⊢
  omega

/-- § 482 mit § 472 ABGB: Jede Dienstbarkeit mit Regelinhalt belastet den Eigentümer nur mit
    Dulden oder Unterlassen: nur ein „Tun“ ist nicht Regelinhalt. -/
theorem nur_tun_nicht_regelinhalt (v : Verpflichtung) :
    regelinhalt v = .nurAusnahmsweise ↔ v = .etwasTun := by
  cases v <;> simp [regelinhalt]

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Die Klagen der Miteigentümer: nur alle gemeinsam ist zulässig; die Alleingänge sind es nicht. -/
theorem klage_beispiele :
    feststellungsklageZulaessig true true = true ∧
    feststellungsklageZulaessig true false = false ∧
    feststellungsklageZulaessig false true = false := by
  decide

/-- Alle Ausgänge der Entscheidungsfunktionen: Wohnrecht, Gebrauch, Sicherstellung, Ausübung. -/
theorem ausgaenge_erreichbar :
    wirktGegenJedenBesitzer .dinglich = some true ∧ wirktGegenJedenBesitzer .schuldrechtlich = none ∧
    regelinhalt .gestattenDerAusuebung = .regelinhalt ∧ regelinhalt .unterlassen = .regelinhalt ∧
    regelinhalt .etwasTun = .nurAusnahmsweise ∧
    ausuebungZulaessig 10 10 = true ∧ ausuebungZulaessig 10 11 = false ∧
    eigenmaechtigeUebertragung true = some false ∧ eigenmaechtigeUebertragung false = none ∧
    wohnrechtArt true true = .fruchtgenuss ∧ wohnrechtArt true false = .wohnungsrecht ∧
    wohnrechtArt false true = .wohnungsrecht ∧
    gebrauchZulaessig false false = true ∧ gebrauchZulaessig true false = false ∧
    gebrauchZulaessig false true = false ∧
    sicherstellungVerlangbar false false = false ∧ sicherstellungVerlangbar true false = true ∧
    sicherstellungVerlangbar false true = true ∧
    beweisthema .servitutBehaupten = .erwerbOderBesitzDesDinglichenRechts ∧
    beweisthema .anmassungBeschweren = .anmassungInSeinerSache := by
  decide

end AustrianLawLean.ABGB.Dienstbarkeiten
