import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ABGB.Adoption
import AustrianLawLean.ABGB.AdoptionWirkung

/-!
# Widerruf und Aufhebung der Annahme an Kindesstatt (§§ 200 bis 203 ABGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ABGB § 200 (`NOR40192997`), § 201
(`NOR40192998`), § 202 (`NOR40192999`), § 203 (`NOR40146818`). Mit `--datum 2028-01-01` abgefragt: dieselben Dokumentnummern, keine bekannte künftige
Fassung.

Zitate:
* **§ 200 Abs 1 ABGB:** „Die gerichtliche Bewilligung ist vom Gericht mit rückwirkender Kraft zu
  widerrufen: 1. von Amts wegen oder auf Antrag eines Vertragsteiles, wenn beim Abschluss des
  Annahmevertrages der Annehmende nicht entscheidungsfähig gewesen ist, außer er hat nach der Erlangung
  seiner Entscheidungsfähigkeit zu erkennen gegeben, dass er die Wahlkindschaft fortsetzen wolle; 2. von
  Amts wegen oder auf Antrag eines Vertragsteiles, wenn ein nicht entscheidungsfähiges Wahlkind selbst
  den Annahmevertrag geschlossen hat, außer es hat der gesetzliche Vertreter oder nach Erlangung der
  Entscheidungsfähigkeit das Wahlkind nachträglich zugestimmt oder das Gericht die verweigerte
  nachträgliche Zustimmung des gesetzlichen Vertreters im Sinne des § 192 Abs. 3 ersetzt; 3. von Amts
  wegen oder auf Antrag eines Vertragsteiles, wenn das Wahlkind durch mehr als eine Person angenommen
  worden ist, außer die Annehmenden sind im Zeitpunkt der Bewilligung miteinander verheiratet gewesen; 4.
  von Amts wegen oder auf Antrag eines Vertragsteiles, wenn der Annahmevertrag ausschließlich oder
  vorwiegend in der Absicht geschlossen worden ist, dem Wahlkind die Führung des Familiennamens des
  Wahlvaters oder der Wahlmutter zu ermöglichen oder den äußeren Schein einer Wahlkindschaft zur
  Verdeckung rechtswidriger geschlechtlicher Beziehungen zu schaffen; 5. auf Antrag eines Vertragsteiles,
  wenn der Annahmevertrag nicht schriftlich geschlossen worden ist und seit dem Eintritt der Rechtskraft
  des Bewilligungsbeschlusses nicht mehr als fünf Jahre verstrichen sind.“
* **§ 200 Abs 2 ABGB:** „Hat einer der Vertragsteile den Widerrufsgrund (Abs. 1 Z 1 bis 3 und 5) bei
  Abschließung des Annahmevertrages nicht gekannt, so gilt in seinem Verhältnis zum anderen Vertragsteil
  der Widerruf insoweit als Aufhebung (§ 201), als er dies beansprucht.“
* **§ 200 Abs 3 ABGB:** „Einem Dritten, der im Vertrauen auf die Gültigkeit der Annahme an Kindesstatt vor
  dem Widerruf Rechte erworben hat, kann nicht eingewendet werden, dass die Bewilligung widerrufen worden
  ist. Zum Nachteil eines der Vertragsteile, der den Widerrufsgrund bei Abschließung des Annahmevertrages
  nicht gekannt hat, kann ein Dritter nicht die Wirkungen des Widerrufes beanspruchen.“
* **§ 201 Abs 1 ABGB:** „Die Wahlkindschaft ist vom Gericht aufzuheben: 1. wenn die Erklärung eines
  Vertragsteiles oder eines Zustimmungsberechtigten durch List oder ungerechte und gegründete Furcht
  veranlasst worden ist und der Betroffene die Aufhebung binnen Jahresfrist nach Entdeckung der Täuschung
  oder Wegfall der Zwangslage beantragt; 2. von Amts wegen, wenn die Aufrechterhaltung der Wahlkindschaft
  das Wohl des minderjährigen oder nicht entscheidungsfähigen Wahlkindes ernstlich gefährden würde; 3. auf
  Antrag des Wahlkindes, wenn die Aufhebung nach Auflösung oder Nichtigerklärung der Ehe der Wahleltern
  oder des leiblichen Elternteils mit dem Wahlelternteil oder nach Auflösung oder Nichtigerklärung der
  eingetragenen Partnerschaft des leiblichen Elternteils mit dem Wahlelternteil oder nach dem Tode des
  Wahlvaters (der Wahlmutter) dem Wohle des Wahlkindes dient und nicht einem gerechtfertigten Anliegen
  des (der) von der Aufhebung betroffenen, wenn auch bereits verstorbenen Wahlvaters (Wahlmutter)
  widerspricht; 4. wenn der Wahlvater (die Wahlmutter) und das Wahlkind die Aufhebung beantragen.“
* **§ 201 Abs 2 ABGB:** „Besteht die Wahlkindschaft gegenüber einem Wahlvater und einer Wahlmutter, so
  darf die Aufhebung im Sinne des Abs. 1 nur beiden gegenüber bewilligt werden; die Aufhebung gegenüber
  einem von ihnen allein ist nur im Falle der Auflösung oder Nichtigerklärung ihrer Ehe zulässig.“
* **§ 202 ABGB:** „(1) Mit dem Eintritt der Rechtskraft des Aufhebungsbeschlusses erlöschen die durch die
  Annahme zwischen dem Wahlvater (der Wahlmutter) und dessen (deren) Nachkommen einerseits und dem
  Wahlkind und dessen Nachkommen andererseits begründeten Rechtsbeziehungen. (2) Mit diesem Zeitpunkt
  leben die familienrechtlichen Beziehungen zwischen den leiblichen Eltern und deren Verwandten einerseits
  und dem Wahlkind und dessen Nachkommen andererseits, soweit sie nach dem § 197 erloschen sind, wieder
  auf.“
* **§ 203 ABGB:** „Ein Widerruf oder eine Aufhebung aus anderen als den in den §§ 200 und 201
  angeführten Gründen ist unzulässig; ebenso eine vertragliche Einigung oder ein Rechtsstreit über die
  Anfechtung des Annahmevertrages.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 200 Abs 1 Z 3 und gemeinsamer Annahme durch Lebensgefährten: VfGH G247/2021 (Pkt 2.5.4, 2.6) äußert sich nur zu § 191 Abs 2, siehe „Spannungen“ in `Adoption.lean`.

**Herkunft der Z 3 (Issue #92, teilweise, 9. 12. 2026; Normtext im RIS gelesen):** Der Widerrufsgrund ist älter als die
Öffnung der gemeinsamen Annahme und wurde bei keiner der späteren Änderungen angepasst. In der Fassung vom 1. 1. 2012
stand er wortgleich in § 184 Abs 1 Z 3 ABGB (`NOR12017905`): „wenn das Wahlkind durch mehr als eine Person angenommen
worden ist, außer die Annehmenden sind im Zeitpunkt der Bewilligung miteinander verheiratet gewesen“. Ihm entsprach
damals das Verbot in § 179 Abs 2 Satz 1 ABGB (`NOR12017895`): „Die Annahme eines Wahlkindes durch mehr als eine Person,
sei es gleichzeitig, sei es, solange die Wahlkindschaft besteht, nacheinander, ist nur zulässig, wenn die Annehmenden
miteinander verheiratet sind.“ Das Verbot ist seither geändert (§ 191 Abs 2, VfGH G119-120/2014 und G247/2021), der
Widerrufsgrund in § 200 Abs 1 Z 3 (`NOR40192997`) nicht. Dass Z 3 deshalb als Gegenstück des alten Verbots zu lesen ist
(`z3Lesart`), ist eine eigene Überlegung aus dem Normvergleich, keine Aussage eines Gerichts oder der Materialien. Im Verfahren
G247/2021 kommt Z 3 nur in der Äußerung der Bundesregierung vor: Der VfGH habe in VfSlg 19.942/2014 (Rz 30 ff) einen
untrennbaren Zusammenhang zwischen § 191 Abs 2 erster Satz idF BGBl I Nr 15/2013 „und den §§193, 197 und 200 Abs1 Z3 ABGB
ausdrücklich verneint“. Eine Entscheidung zur Anwendung der Z 3 auf Lebensgefährten fehlt (OGH-Volltextsuche ab 6. 12. 2021
zu ‚Lebensgefährten‘, ‚Wahlkind‘, „Annahme an Kindes statt“, ‚G 247/2021‘; VfGH-Volltext „200 Abs 1 Z 3“: keine Treffer).

Abgefragt wurde beim OGH (Justiz) zu `ABGB §193` bis `§195` und `§199`; zu §§ 200 bis 203 keine eigene
Abfrage, weil die Bestimmungen die Wirkungen der Annahme nur beenden und im Modul nichts über den Wortlaut
hinaus behauptet wird. Keine einschlägige Rechtsprechung gefunden (siehe `Adoption.lean`).

## Befunde

* **Ein mündlicher Vertrag blockiert die Bewilligung nicht, ist aber fünf Jahre widerrufbar
  (`muendlich_widerrufbar_nur_fuenf_jahre`):** § 192 Abs 1 verlangt den schriftlichen Vertrag; ist er
  trotzdem nicht schriftlich, widerruft das Gericht nur auf Antrag eines Vertragsteils, und nur, solange nicht mehr als fünf
  Jahre seit der Rechtskraft verstrichen sind (§ 200 Abs 1 Z 5; `fuenf_jahre_beispiele`). Danach bleibt die Annahme bestehen. Alle anderen Gründe
  sind nicht befristet.
* **Zwei Annehmende ohne Paarbeziehung: widerrufbar (`ohne_paarbeziehung_widerrufbar`).** Für Lebensgefährten und
  eingetragene Partner folgt das Modell einer Lesart, nicht dem Wortlaut (`lebensgefaehrten_wortlaut_ne_lesart`,
  siehe „Spannungen“ in `Adoption.lean`).
* **Gutgläubige Dritte (`dritter_geschuetzt`):** Wer im Vertrauen auf die Gültigkeit Rechte erworben hat,
  muss den Widerruf nicht gegen sich gelten lassen (§ 200 Abs 3).
* **Aufhebung auch durch gemeinsamen Antrag (`gemeinsamer_antrag_hebt_auf`):** Wahlelternteil und Wahlkind
  können gemeinsam die Aufhebung beantragen (§ 201 Abs 1 Z 4). Dass eine vertragliche Einigung oder ein
  Rechtsstreit über die Anfechtung des Annahmevertrages unzulässig ist (§ 203 zweiter Halbsatz), ist nicht
  modelliert; `ohne_grund_unzulaessig` zeigt nur den ersten Halbsatz (kein Grund, keine Beendigung).
* **Beide oder keiner (`aufhebung_nur_gegen_beide`):** Die Aufhebung gegenüber nur einem von zwei
  Wahleltern ist nur bei Auflösung oder Nichtigerklärung ihrer Ehe zulässig (§ 201 Abs 2).
* **Aufhebung stellt wieder her (`aufhebung_stellt_leibliche_her`):** Mit der Rechtskraft des
  Aufhebungsbeschlusses leben die nach § 197 erloschenen Beziehungen zu den leiblichen Eltern wieder auf;
  die zu den Wahleltern erlöschen (§ 202). Das gilt für jede Annahmeart.
* **Kein sonstiger Grund (`ohne_grund_unzulaessig`):** Ohne einen Grund der §§ 200, 201 ist weder
  Widerruf noch Aufhebung zulässig (§ 203).

**Annahmen:** Wertungsfragen sind dreiwertige Parameter (`Grundlagen.Wertung.Wertung`, Voreinstellung
`offen`), Tatsachen- und Verfahrensfragen sind `Bool`- bzw. `Nat`-Parameter. `widerrufsgruende` und
`aufhebungsgruende` sammeln feststehende Gründe, `offeneWiderrufsgruende` und `offeneAufhebungsgruende` die
offenen Wertungsgründe; `widerrufbar`, `aufhebbar` und `beendigungZulaessig` liefern dreiwertige
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`). Ein feststehender Grund schlägt jede offene Wertung.

**Fristen (Kalendertage, § 902 Abs 2 ABGB):**
* **Fünf Jahre (§ 200 Abs 1 Z 5, `fuenfJahreEingehalten`):** Der Wortlaut verlangt, dass seit der Rechtskraft „nicht mehr als fünf Jahre
  verstrichen sind“, sagt aber nicht, ob es auf den Tag des Antrags oder den Tag der Entscheidung ankommt. Eine Entscheidung dazu fand
  sich nicht, die Materialien von 1960 sind nicht gelesen. Fest ist das Ergebnis deshalb nur, wo beide Lesarten übereinstimmen: `ja`, wenn Antrag und
  Entscheidung in den fünf Jahren liegen, `nein`, wenn schon der Antrag zu spät kommt. Liegt der Antrag in den fünf Jahren und die
  Entscheidung danach oder ist ihr Tag nicht bekannt, bleibt es `offen`. Fällt das Ende auf einen Samstag, Sonntag oder Feiertag und kommt
  der Antrag am nächsten Werktag, ist es ebenfalls `offen`: Nur wenn der Antrag die Frist wahrt, kann § 903 Satz 3 ABGB gelten.
* **Jahresfrist (§ 201 Abs 1 Z 1, `antragBinnenJahresfrist`):** Hier wahrt nach dem Wortlaut der Antrag die Frist. Ein Ende an einem Samstag,
  Sonntag oder Feiertag rückt auf den nächsten Werktag; das ist eine Folgerung aus der Regel für materielle Fristen
  (`Grundlagen.MaterielleFrist`), keine Entscheidung zu § 201.
* Wird eine Hemmung oder Unterbrechung behauptet, ist eine sonst abgelaufene Frist `offen`. Ob § 1497 ABGB für diese Fristen analog
  gilt, ist nicht geprüft.
* Die früheren §§ 184 und 184a ABGB (`NOR12017905`, `NOR12017906`) hatten denselben Fristwortlaut; ein eigenes Übergangsrecht braucht das
  Modell für die Fristen deshalb nicht.

## Wertungen (AP 177)

Die fünf unbestimmten Rechtsbegriffe und gerichtlichen Wertungsfelder dieses Moduls sind als
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit Voreinstellung `offen` modelliert:
* `WiderrufLage.namensOderSchein` (§ 200 Abs 1 Z 4: „ausschließlich oder vorwiegend in der Absicht …“ /
  Schaffung des äußeren Scheins einer Wahlkindschaft; früher `Bool := false`, stille Verneinung).
* `AufhebungLage.listOderFurcht` (§ 201 Abs 1 Z 1: „durch List oder ungerechte und gegründete Furcht
  veranlasst“; früher `Bool := false`; greift nur bei gestelltem Antrag binnen Jahresfrist).
* `AufhebungLage.wohlErnstlichGefaehrdet` (§ 201 Abs 1 Z 2: „das Wohl des minderjährigen oder nicht
  entscheidungsfähigen Wahlkindes ernstlich gefährden würde“; früher `Bool := false`).
* `AufhebungLage.dientWohlDesWahlkindes` (§ 201 Abs 1 Z 3: „dem Wohle des Wahlkindes dient“; früher
  `Bool := false`; greift nur bei Ereignis und Antrag des Wahlkindes).
* `AufhebungLage.widerspricht` (§ 201 Abs 1 Z 3: „einem gerechtfertigten Anliegen des (der) von der
  Aufhebung betroffenen, wenn auch bereits verstorbenen Wahlvaters (Wahlmutter) widerspricht“; früher
  `Bool := false`, stille Verneinung des Widerspruchs).

Dazu kommen seit 22. 12. 2026 die beiden Fristfelder `WiderrufLage.nichtMehrAlsFuenfJahre` und `AufhebungLage.antragInJahresfrist`,
ebenfalls mit Voreinstellung `offen`; ihre Werte liefern `fuenfJahreEingehalten` und `antragBinnenJahresfrist`.

Alle Entscheidungsfunktionen (`widerrufbar`, `widerrufbarWortlaut`, `aufhebbar`, `beendigungZulaessig`)
sind mit der früheren Bool-Logik auf entschiedenen Eingaben deckungsgleich, monoton in der
Informationsordnung (`Grundlagen.Wertung.Wertung.Verfeinert`) und exakt (jeder Offen-Ausgang besitzt zwei
entschiedene Verfeinerungen mit Ergebnis `ja` bzw. `nein`): `widerrufbar_entschieden`,
`widerrufbar_monoton`, `widerrufbar_bestimmt_bleibt`, `widerrufbar_exakt`,
`widerrufbarWortlaut_entschieden`, `widerrufbarWortlaut_monoton`, `widerrufbarWortlaut_bestimmt_bleibt`,
`widerrufbarWortlaut_exakt`, `aufhebbar_entschieden`, `aufhebbar_monoton`, `aufhebbar_bestimmt_bleibt`,
`aufhebbar_exakt`, `beendigungZulaessig_entschieden`, `beendigungZulaessig_monoton`,
`beendigungZulaessig_bestimmt_bleibt`, `beendigungZulaessig_exakt`.

**Verbleibende `Bool`-Parameter und ihre Einordnung (Offenlegung nach AGENTS.md 3.2):**
* `WiderrufLage.annehmenderNichtEntscheidungsfaehig : Bool := false` (Fähigkeits- und Statusparameter zu
  § 200 Abs 1 Z 1; die Voreinstellung `false` folgt der gesetzlichen Zweifelsvermutung der
  Entscheidungsfähigkeit Volljähriger nach § 24 Abs 2 Satz 2 ABGB und verneint diesen Z-1-Widerrufsgrund,
  solange er nicht ausdrücklich gesetzt ist).
* `WiderrufLage.annehmenderSetztFort : Bool := false` (Erklärungs- und Verhaltenstatsache zu Z 1; streng).
* `WiderrufLage.wahlkindNichtEntscheidungsfaehigSelbst : Bool := false`,
  `WiderrufLage.nachtraeglichZugestimmt : Bool := false` (Verfahrenstatsachen zu Z 2).
* `WiderrufLage.mehrAlsEineAnnehmende : Bool := false` (Tatsachenparameter zu Z 3).
* `WiderrufLage.schriftlich : Bool := true` (Formtatsache zu Z 5; die Voreinstellung `true` bildet den
  Regelfall der vorgeschriebenen Schriftform ab und verneint damit den Z-5-Widerrufsgrund, solange nicht
  `false` gesetzt wird).
* `AufhebungLage.antragGestellt : Bool := false`, `AufhebungLage.ereignis : Bool := false`,
  `AufhebungLage.antragWahlkind : Bool := false`, `AufhebungLage.beideBeantragen : Bool := false`
  (reine Verfahrens- und Ereignistatsachen zu § 201 Abs 1 Z 1, 3 und 4; streng `false`).
* Funktionsparameter ohne Voreinstellung: `gilt_als_aufhebung` (`nichtGekannt`, `beansprucht`),
  `widerrufGegenDritten` (`imVertrauenErworben`, Schutz gutgläubiger Dritter nach § 200 Abs 3),
  `aufhebungZulaessigGegenueber` (`zweiWahleltern`, `gegenNurEinen`, `eheAufgeloest`) sowie die
  Beziehungsfelder in `Beziehungen` (`wahl`, `mutter`, `vater`).

## Nicht modelliert

* Rückabwicklung (Folgen des Widerrufs im Einzelnen, Namensänderung, Unterhalt, Erbrechte bei
  Aufhebung), die Verfahren, die Abstufung zwischen Amtswegigkeit und Antrag nach Abs 1 Z 1 bis 4 (nur
  Z 5 ist nur auf Antrag), die Mitwirkung von Dritten und Wirkungen auf Nachkommen im Einzelnen.
* Der Tod des Wahlelternteils in § 201 Abs 1 Z 3 (als Tatsache `ereignis`), die Prüfung des Wohls des
  Wahlkindes und des gerechtfertigten Anliegens des Wahlelternteils (Wertungen, Parameter).
* Was „beanspruchen“ in § 200 Abs 2 im Einzelnen bewirkt (Aufhebung statt Widerruf).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 200 bis 203 ABGB | `muendlich_widerrufbar_nur_fuenf_jahre`, `aufhebung_stellt_leibliche_her`, `aufhebung_nur_gegen_beide`, `ohne_grund_unzulaessig`

namespace AustrianLawLean.ABGB.AdoptionEnde

open AustrianLawLean.ABGB.AdoptionWirkung
open AustrianLawLean.ABGB.Adoption (Paarbeziehung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.Grundlagen.WertungSchnittstelle
  (entscheideWertung entscheideWertung_verfeinert entscheideWertung_ne_offen entscheideWertung_ofBool
   entscheideWertung_und_ja entscheideWertung_und_nein entscheideWertung_oder_ja entscheideWertung_oder_nein
   entscheideWertung_nicht_ja entscheideWertung_nicht_nein)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung)

/-! ## Widerruf (§ 200) -/

/-- Die Gründe des § 200 Abs 1 Z 1 bis 5. -/
inductive Widerrufsgrund where
  /-- Z 1: Der Annehmende war beim Vertragsabschluss nicht entscheidungsfähig. -/
  | annehmenderNichtEntscheidungsfaehig
  /-- Z 2: Ein nicht entscheidungsfähiges Wahlkind hat selbst den Vertrag geschlossen. -/
  | wahlkindNichtEntscheidungsfaehig
  /-- Z 3: Mehrere Annehmende, nicht miteinander verheiratet. -/
  | mehrereNichtVerheiratet
  /-- Z 4: Namens- oder Scheinabsicht. -/
  | namensOderScheinabsicht
  /-- Z 5: Der Vertrag wurde nicht schriftlich geschlossen und seit der Rechtskraft sind nicht mehr als
      fünf Jahre verstrichen. -/
  | nichtSchriftlich
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen für den Widerruf (§ 200 Abs 1 ABGB). -/
structure WiderrufLage where
  /-- Z 1: Der Annehmende war nicht entscheidungsfähig (Fähigkeits- und Statusparameter; `false` folgt der
      gesetzlichen Zweifelsvermutung des § 24 Abs 2 Satz 2 ABGB und verneint diesen Z-1-Widerrufsgrund,
      solange er nicht gesetzt ist). -/
  annehmenderNichtEntscheidungsfaehig : Bool := false
  /-- Z 1 Ausnahme: Er hat nach Erlangung der Entscheidungsfähigkeit zu erkennen gegeben, dass er die
      Wahlkindschaft fortsetzen wolle (Erklärungstatsache, streng `false`). -/
  annehmenderSetztFort : Bool := false
  /-- Z 2: Ein nicht entscheidungsfähiges Wahlkind hat selbst den Vertrag geschlossen (Verfahrenstatsache). -/
  wahlkindNichtEntscheidungsfaehigSelbst : Bool := false
  /-- Z 2 Ausnahme: nachträgliche Zustimmung des gesetzlichen Vertreters oder (nach Erlangung der
      Entscheidungsfähigkeit) des Wahlkindes, oder gerichtliche Ersetzung nach § 192 Abs 3 (Verfahrenstatsache). -/
  nachtraeglichZugestimmt : Bool := false
  /-- Z 3: Das Wahlkind ist durch mehr als eine Person angenommen worden (Tatsache). -/
  mehrAlsEineAnnehmende : Bool := false
  /-- Z 3 Ausnahme („im Zeitpunkt der Bewilligung miteinander verheiratet“) und ihre Erweiterung:
      Beziehung der Annehmenden zueinander. Die Lesart (siehe „Spannungen“ in `Adoption.lean`) nimmt
      eingetragene Partner und Lebensgefährten von Z 3 aus. -/
  beziehung : Paarbeziehung := .verheiratet
  /-- Z 4: Der Vertrag wurde ausschließlich oder vorwiegend in Namens- oder Scheinabsicht geschlossen
      (gerichtliche Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  namensOderSchein : Wertung := .offen
  /-- Z 5: Der Vertrag wurde schriftlich geschlossen (Formtatsache; `true` bildet den Regelfall der
      vorgeschriebenen Schriftform ab und verneint damit den Z-5-Widerrufsgrund, solange nicht `false`
      gesetzt wird). -/
  schriftlich : Bool := true
  /-- Z 5: Seit dem Eintritt der Rechtskraft des Bewilligungsbeschlusses sind nicht mehr als fünf Jahre verstrichen
      (zu berechnen mit `fuenfJahreEingehalten`; Voreinstellung `Wertung.offen`). -/
  nichtMehrAlsFuenfJahre : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `WiderrufLage`: `l'` verfeinert `l`, wenn `namensOderSchein` und
    `nichtMehrAlsFuenfJahre` verfeinert werden und alle Tatsachenfelder gleich bleiben. -/
def WiderrufLage.Verfeinert (l l' : WiderrufLage) : Prop :=
  l.annehmenderNichtEntscheidungsfaehig = l'.annehmenderNichtEntscheidungsfaehig ∧
  l.annehmenderSetztFort = l'.annehmenderSetztFort ∧
  l.wahlkindNichtEntscheidungsfaehigSelbst = l'.wahlkindNichtEntscheidungsfaehigSelbst ∧
  l.nachtraeglichZugestimmt = l'.nachtraeglichZugestimmt ∧
  l.mehrAlsEineAnnehmende = l'.mehrAlsEineAnnehmende ∧
  l.beziehung = l'.beziehung ∧
  Wertung.Verfeinert l.namensOderSchein l'.namensOderSchein ∧
  l.schriftlich = l'.schriftlich ∧
  Wertung.Verfeinert l.nichtMehrAlsFuenfJahre l'.nichtMehrAlsFuenfJahre

/-- Alle Wertungsfelder einer `WiderrufLage` sind entschieden. -/
def WiderrufLage.entschieden (l : WiderrufLage) : Prop :=
  l.namensOderSchein ≠ .offen ∧ l.nichtMehrAlsFuenfJahre ≠ .offen

/-- § 200 Abs 1 Z 5: Sind seit der Rechtskraft (`rechtskraft`) nicht mehr als fünf Jahre verstrichen? Der Wortlaut lässt offen, ob es auf
    den Tag des Antrags oder den Tag der Entscheidung ankommt (siehe Kopf). `ja`, wenn beide in den fünf Jahren liegen; `nein`, wenn schon
    der Antrag zu spät kommt; sonst `offen`. `entscheidung = none`: noch nicht entschieden oder nicht bekannt. `hemmungBehauptet`: Eine
    Hemmung oder Unterbrechung ist behauptet; dann ist ein sonst verspäteter Antrag `offen`. -/
def fuenfJahreEingehalten (k : Fristkalender) (rechtskraft antrag : Datum) (entscheidung : Option Datum)
    (hemmungBehauptet : Bool) : Wertung :=
  let ende := Datum.plusJahre rechtskraft 5
  match inFristMitHemmung k ende antrag hemmungBehauptet with
  | .nein => .nein
  | _ => if Datum.le antrag ende && entscheidung.any (Datum.le · ende) then .ja else .offen

/-- § 200 Abs 1 Z 5 als Kleene-Wertung: Bei Schriftform steht `Wertung.nein` fest. -/
def WiderrufLage.z5Wertung (l : WiderrufLage) : Wertung :=
  Wertung.und (Wertung.ofBool !l.schriftlich) l.nichtMehrAlsFuenfJahre

/-- § 200 Abs 1 Z 3 nach dem reinen Wortlaut: Nur Annehmende, die „im Zeitpunkt der Bewilligung miteinander
    verheiratet gewesen“ sind, sind ausgenommen. -/
def z3Wortlaut (l : WiderrufLage) : Bool := l.mehrAlsEineAnnehmende && l.beziehung != .verheiratet

/-- § 200 Abs 1 Z 3 nach der Lesart des Modells (Lesart, keine Entscheidung): Die Ausnahme gilt auch für
    eingetragene Partner und Lebensgefährten, denn der VfGH hat die gemeinsame Annahme durch sie für
    zulässig erklärt (G119-120/2014, G247/2021); Z 3 trifft nur Annehmende ohne Paarbeziehung. -/
def z3Lesart (l : WiderrufLage) : Bool := l.mehrAlsEineAnnehmende && l.beziehung == .keine

/-- § 200 Abs 1 ABGB: Alle feststehend erfüllten Widerrufsgründe, in der Reihenfolge der Ziffern (Z 3 nach
    der Lesart `z3Lesart`). Offene Wertungen der Z 4 und 5 werden hier nicht als feststehend geführt, sondern in
    `offeneWiderrufsgruende` ausgewiesen (AP 177). -/
def widerrufsgruende (l : WiderrufLage) : List Widerrufsgrund :=
  (if l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort
   then [Widerrufsgrund.annehmenderNichtEntscheidungsfaehig] else []) ++
  (if l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt
   then [Widerrufsgrund.wahlkindNichtEntscheidungsfaehig] else []) ++
  (if z3Lesart l then [Widerrufsgrund.mehrereNichtVerheiratet] else []) ++
  (if l.namensOderSchein == .ja then [Widerrufsgrund.namensOderScheinabsicht] else []) ++
  (if l.z5Wertung == .ja then [Widerrufsgrund.nichtSchriftlich] else [])

/-- Wie `widerrufsgruende`, aber Z 3 nach dem reinen Wortlaut (`z3Wortlaut`). -/
def widerrufsgruendeWortlaut (l : WiderrufLage) : List Widerrufsgrund :=
  (if l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort
   then [Widerrufsgrund.annehmenderNichtEntscheidungsfaehig] else []) ++
  (if l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt
   then [Widerrufsgrund.wahlkindNichtEntscheidungsfaehig] else []) ++
  (if z3Wortlaut l then [Widerrufsgrund.mehrereNichtVerheiratet] else []) ++
  (if l.namensOderSchein == .ja then [Widerrufsgrund.namensOderScheinabsicht] else []) ++
  (if l.z5Wertung == .ja then [Widerrufsgrund.nichtSchriftlich] else [])

/-- Offene Gründe des Widerrufs (§ 200 Abs 1 Z 4: Namens- oder Scheinabsicht; Z 5: fünf Jahre). -/
def offeneWiderrufsgruende (l : WiderrufLage) : List Widerrufsgrund :=
  (if l.namensOderSchein == .offen then [Widerrufsgrund.namensOderScheinabsicht] else []) ++
  (if l.z5Wertung == .offen then [Widerrufsgrund.nichtSchriftlich] else [])

/-- Ist die Bewilligung zu widerrufen (dreiwertig, AP 177; Z 3 nach `z3Lesart`)?
    Jeder feststehende Widerrufsgrund liefert `Wertung.ja`, auch bei offenen Gründen; fehlt ein
    feststehender Grund, bleibt es bei einem offenen Grund (Z 4 oder Z 5) bei `Wertung.offen`, sonst `Wertung.nein`. -/
def widerrufbar (l : WiderrufLage) : Wertung :=
  if !(widerrufsgruende l).isEmpty then .ja
  else if !(offeneWiderrufsgruende l).isEmpty then .offen
  else .nein

/-- Wie `widerrufbar`, aber mit Z 3 nach dem reinen Wortlaut (`z3Wortlaut`). -/
def widerrufbarWortlaut (l : WiderrufLage) : Wertung :=
  if !(widerrufsgruendeWortlaut l).isEmpty then .ja
  else if !(offeneWiderrufsgruende l).isEmpty then .offen
  else .nein

/-- § 200 Abs 1: Von Amts wegen oder auf Antrag (Z 1 bis 4), nur auf Antrag (Z 5). -/
def Widerrufsgrund.vonAmtsWegen : Widerrufsgrund → Bool
  | .nichtSchriftlich => false
  | _ => true

/-- § 200 Abs 2: Hat ein Vertragsteil den Grund (Z 1 bis 3 und 5; nicht Z 4) nicht gekannt, so gilt der
    Widerruf ihm gegenüber, wenn er es beansprucht, als Aufhebung. -/
def gilt_als_aufhebung (g : Widerrufsgrund) (nichtGekannt beansprucht : Bool) : Bool :=
  decide (g ≠ .namensOderScheinabsicht) && nichtGekannt && beansprucht

/-- § 200 Abs 3 ABGB: Kann einem Dritten, der im Vertrauen auf die Gültigkeit Rechte erworben hat, der
    Widerruf eingewendet werden? Nur wenn er nicht (im Vertrauen) Rechte erworben hat. -/
def widerrufGegenDritten (imVertrauenErworben : Bool) : Bool := !imVertrauenErworben

/-- Hilfssatz: `widerrufbar` ist exakt die Kleene-Disjunktion der drei Tatsachen-Widerrufsgründe (Z 1 bis 3),
    der Wertung `namensOderSchein` und der Z 5. -/
theorem widerrufbar_eq_kleene (l : WiderrufLage) :
    widerrufbar l =
      Wertung.oder
        (Wertung.ofBool
          ((l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort) ||
           (l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt) ||
           z3Lesart l))
        (Wertung.oder l.namensOderSchein l.z5Wertung) := by
  unfold widerrufbar widerrufsgruende offeneWiderrufsgruende
  cases (l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort) <;>
    cases (l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt) <;>
    cases z3Lesart l <;>
    cases l.z5Wertung <;>
    cases l.namensOderSchein <;> rfl

/-- Hilfssatz: `widerrufbarWortlaut` als Kleene-Disjunktion. -/
theorem widerrufbarWortlaut_eq_kleene (l : WiderrufLage) :
    widerrufbarWortlaut l =
      Wertung.oder
        (Wertung.ofBool
          ((l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort) ||
           (l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt) ||
           z3Wortlaut l))
        (Wertung.oder l.namensOderSchein l.z5Wertung) := by
  unfold widerrufbarWortlaut widerrufsgruendeWortlaut offeneWiderrufsgruende
  cases (l.annehmenderNichtEntscheidungsfaehig && !l.annehmenderSetztFort) <;>
    cases (l.wahlkindNichtEntscheidungsfaehigSelbst && !l.nachtraeglichZugestimmt) <;>
    cases z3Wortlaut l <;>
    cases l.z5Wertung <;>
    cases l.namensOderSchein <;> rfl

/-- **Satz (Verhaltenserhalt, `widerrufbar`, AP 177):** Bei entschiedenen Feldern `namensOderSchein` und
    `nichtMehrAlsFuenfJahre` gibt es keinen offenen Widerrufsgrund und `widerrufbar` entspricht exakt der früheren Bool-Logik. -/
theorem widerrufbar_entschieden (l : WiderrufLage) (b b5 : Bool) (h : l.namensOderSchein = Wertung.ofBool b)
    (h5 : l.nichtMehrAlsFuenfJahre = Wertung.ofBool b5) :
    offeneWiderrufsgruende l = [] ∧ widerrufbar l = Wertung.ofBool !(widerrufsgruende l).isEmpty := by
  have ho : offeneWiderrufsgruende l = [] := by
    unfold offeneWiderrufsgruende WiderrufLage.z5Wertung; rw [h, h5]
    cases b <;> cases b5 <;> cases l.schriftlich <;> rfl
  refine ⟨ho, ?_⟩
  unfold widerrufbar
  rw [ho]
  cases (widerrufsgruende l).isEmpty <;> rfl

/-- Hilfssatz: Z 5 ist monoton in der Fristwertung. -/
theorem WiderrufLage.z5_monoton {l l' : WiderrufLage} (h8 : l.schriftlich = l'.schriftlich)
    (h9 : Wertung.Verfeinert l.nichtMehrAlsFuenfJahre l'.nichtMehrAlsFuenfJahre) :
    Wertung.Verfeinert l.z5Wertung l'.z5Wertung := by
  unfold WiderrufLage.z5Wertung
  rw [← h8]
  exact Wertung.und_mono (Wertung.verfeinert_refl _) h9

/-- **Satz (Monotonie, `widerrufbar`, AP 177).** -/
theorem widerrufbar_monoton {l l' : WiderrufLage} (h : l.Verfeinert l') :
    Wertung.Verfeinert (widerrufbar l) (widerrufbar l') := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  rw [widerrufbar_eq_kleene l, widerrufbar_eq_kleene l']
  have hz : z3Lesart l' = z3Lesart l := by simp [z3Lesart, h5, h6]
  rw [← h1, ← h2, ← h3, ← h4, hz]
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono h7 (WiderrufLage.z5_monoton h8 h9))

/-- **Satz (bestimmt bleibt bestimmt, `widerrufbar`, AP 177).** -/
theorem widerrufbar_bestimmt_bleibt {l l' : WiderrufLage} (h : l.Verfeinert l')
    (hb : widerrufbar l ≠ .offen) : widerrufbar l' = widerrufbar l :=
  (Wertung.gleich_wenn_bestimmt (widerrufbar_monoton h) hb).symm

/-- **Satz (Verhaltenserhalt, `widerrufbarWortlaut`, AP 177):** Bei entschiedenen Feldern `namensOderSchein` und
    `nichtMehrAlsFuenfJahre` gibt es keinen offenen Widerrufsgrund und `widerrufbarWortlaut` entspricht exakt der früheren Bool-Logik. -/
theorem widerrufbarWortlaut_entschieden (l : WiderrufLage) (b b5 : Bool) (h : l.namensOderSchein = Wertung.ofBool b)
    (h5 : l.nichtMehrAlsFuenfJahre = Wertung.ofBool b5) :
    offeneWiderrufsgruende l = [] ∧ widerrufbarWortlaut l = Wertung.ofBool !(widerrufsgruendeWortlaut l).isEmpty := by
  have ho : offeneWiderrufsgruende l = [] := by
    unfold offeneWiderrufsgruende WiderrufLage.z5Wertung; rw [h, h5]
    cases b <;> cases b5 <;> cases l.schriftlich <;> rfl
  refine ⟨ho, ?_⟩
  unfold widerrufbarWortlaut
  rw [ho]
  cases (widerrufsgruendeWortlaut l).isEmpty <;> rfl

/-- **Satz (Monotonie, `widerrufbarWortlaut`, AP 177).** -/
theorem widerrufbarWortlaut_monoton {l l' : WiderrufLage} (h : l.Verfeinert l') :
    Wertung.Verfeinert (widerrufbarWortlaut l) (widerrufbarWortlaut l') := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  rw [widerrufbarWortlaut_eq_kleene l, widerrufbarWortlaut_eq_kleene l']
  have hz : z3Wortlaut l' = z3Wortlaut l := by simp [z3Wortlaut, h5, h6]
  rw [← h1, ← h2, ← h3, ← h4, hz]
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono h7 (WiderrufLage.z5_monoton h8 h9))

/-- **Satz (bestimmt bleibt bestimmt, `widerrufbarWortlaut`, AP 177).** -/
theorem widerrufbarWortlaut_bestimmt_bleibt {l l' : WiderrufLage} (h : l.Verfeinert l')
    (hb : widerrufbarWortlaut l ≠ .offen) : widerrufbarWortlaut l' = widerrufbarWortlaut l :=
  (Wertung.gleich_wenn_bestimmt (widerrufbarWortlaut_monoton h) hb).symm

/-- **Satz (Monotonie feststehender Widerrufsgründe, AP 177).** -/
theorem widerrufsgruende_monoton {l l' : WiderrufLage} (h : l.Verfeinert l') {g : Widerrufsgrund}
    (hg : g ∈ widerrufsgruende l) : g ∈ widerrufsgruende l' := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  have hz : z3Lesart l' = z3Lesart l := by simp [z3Lesart, h5, h6]
  have hz5 := WiderrufLage.z5_monoton h8 h9
  unfold widerrufsgruende at hg ⊢
  rw [← h1, ← h2, ← h3, ← h4, hz]
  rw [List.mem_append, List.mem_append] at hg ⊢
  rcases hg with (hg | hg) | hg
  · exact Or.inl (Or.inl hg)
  · left; right
    cases hn1 : l.namensOderSchein <;> cases hn2 : l'.namensOderSchein <;> simp_all [Wertung.Verfeinert]
  · right
    cases hv1 : l.z5Wertung <;> cases hv2 : l'.z5Wertung <;> simp_all [Wertung.Verfeinert]

/-- Hilfsfunktion zur konstruktiven Verfeinerung einer `WiderrufLage`. -/
private def WiderrufLage.verfeinere (l : WiderrufLage) (pos : Bool) : WiderrufLage :=
  { l with
    namensOderSchein := entscheideWertung l.namensOderSchein (if pos then .ja else .nein)
    nichtMehrAlsFuenfJahre := entscheideWertung l.nichtMehrAlsFuenfJahre (if pos then .ja else .nein) }

private theorem WiderrufLage.verfeinere_verfeinert (l : WiderrufLage) (pos : Bool) :
    l.Verfeinert (l.verfeinere pos) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, entscheideWertung_verfeinert _ _, rfl, entscheideWertung_verfeinert _ _⟩

private theorem WiderrufLage.verfeinere_entschieden (l : WiderrufLage) (pos : Bool) :
    (l.verfeinere pos).entschieden := by
  have hw : (if pos then Wertung.ja else Wertung.nein) ≠ .offen := by cases pos <;> decide
  exact ⟨entscheideWertung_ne_offen _ _ hw, entscheideWertung_ne_offen _ _ hw⟩

private theorem WiderrufLage.z5_verfeinere_ja (l : WiderrufLage) :
    (l.verfeinere true).z5Wertung = entscheideWertung l.z5Wertung .ja := by
  unfold WiderrufLage.z5Wertung WiderrufLage.verfeinere
  simp only [↓reduceIte]
  rw [entscheideWertung_und_ja, entscheideWertung_ofBool]

private theorem WiderrufLage.z5_verfeinere_nein (l : WiderrufLage) :
    (l.verfeinere false).z5Wertung = entscheideWertung l.z5Wertung .nein := by
  unfold WiderrufLage.z5Wertung WiderrufLage.verfeinere
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [entscheideWertung_und_nein, entscheideWertung_ofBool]

private theorem widerrufbar_verfeinere_ja (l : WiderrufLage) :
    widerrufbar (l.verfeinere true) = entscheideWertung (widerrufbar l) .ja := by
  rw [widerrufbar_eq_kleene (l.verfeinere true), widerrufbar_eq_kleene l]
  have hz : z3Lesart (l.verfeinere true) = z3Lesart l := rfl
  have hns : (l.verfeinere true).namensOderSchein = entscheideWertung l.namensOderSchein .ja := rfl
  change Wertung.oder (Wertung.ofBool _) (Wertung.oder (l.verfeinere true).namensOderSchein (l.verfeinere true).z5Wertung) = _
  rw [hns, l.z5_verfeinere_ja, entscheideWertung_oder_ja, entscheideWertung_oder_ja, entscheideWertung_ofBool]
  rfl

private theorem widerrufbar_verfeinere_nein (l : WiderrufLage) :
    widerrufbar (l.verfeinere false) = entscheideWertung (widerrufbar l) .nein := by
  rw [widerrufbar_eq_kleene (l.verfeinere false), widerrufbar_eq_kleene l]
  have hns : (l.verfeinere false).namensOderSchein = entscheideWertung l.namensOderSchein .nein := rfl
  change Wertung.oder (Wertung.ofBool _) (Wertung.oder (l.verfeinere false).namensOderSchein (l.verfeinere false).z5Wertung) = _
  rw [hns, l.z5_verfeinere_nein, entscheideWertung_oder_nein, entscheideWertung_oder_nein, entscheideWertung_ofBool]
  rfl

/-- **Satz (Exaktheit, `widerrufbar`, AP 177):** Liefert `widerrufbar l` `Wertung.offen`, so existieren zwei
    entschiedene Verfeinerungen mit Ergebnis `Wertung.ja` und `Wertung.nein`. -/
theorem widerrufbar_exakt (l : WiderrufLage) (ho : widerrufbar l = .offen) :
    ∃ l1 l2 : WiderrufLage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ l1.entschieden ∧ l2.entschieden ∧
      widerrufbar l1 = .ja ∧ widerrufbar l2 = .nein :=
  ⟨l.verfeinere true, l.verfeinere false,
   l.verfeinere_verfeinert true, l.verfeinere_verfeinert false,
   l.verfeinere_entschieden true, l.verfeinere_entschieden false,
   by rw [widerrufbar_verfeinere_ja, ho]; rfl,
   by rw [widerrufbar_verfeinere_nein, ho]; rfl⟩

private theorem widerrufbarWortlaut_verfeinere_ja (l : WiderrufLage) :
    widerrufbarWortlaut (l.verfeinere true) = entscheideWertung (widerrufbarWortlaut l) .ja := by
  rw [widerrufbarWortlaut_eq_kleene (l.verfeinere true), widerrufbarWortlaut_eq_kleene l]
  have hns : (l.verfeinere true).namensOderSchein = entscheideWertung l.namensOderSchein .ja := rfl
  change Wertung.oder (Wertung.ofBool _) (Wertung.oder (l.verfeinere true).namensOderSchein (l.verfeinere true).z5Wertung) = _
  rw [hns, l.z5_verfeinere_ja, entscheideWertung_oder_ja, entscheideWertung_oder_ja, entscheideWertung_ofBool]
  rfl

private theorem widerrufbarWortlaut_verfeinere_nein (l : WiderrufLage) :
    widerrufbarWortlaut (l.verfeinere false) = entscheideWertung (widerrufbarWortlaut l) .nein := by
  rw [widerrufbarWortlaut_eq_kleene (l.verfeinere false), widerrufbarWortlaut_eq_kleene l]
  have hns : (l.verfeinere false).namensOderSchein = entscheideWertung l.namensOderSchein .nein := rfl
  change Wertung.oder (Wertung.ofBool _) (Wertung.oder (l.verfeinere false).namensOderSchein (l.verfeinere false).z5Wertung) = _
  rw [hns, l.z5_verfeinere_nein, entscheideWertung_oder_nein, entscheideWertung_oder_nein, entscheideWertung_ofBool]
  rfl

/-- **Satz (Exaktheit, `widerrufbarWortlaut`, AP 177):** Liefert `widerrufbarWortlaut l` `Wertung.offen`,
    so existieren zwei entschiedene Verfeinerungen mit Ergebnis `Wertung.ja` und `Wertung.nein`. -/
theorem widerrufbarWortlaut_exakt (l : WiderrufLage) (ho : widerrufbarWortlaut l = .offen) :
    ∃ l1 l2 : WiderrufLage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ l1.entschieden ∧ l2.entschieden ∧
      widerrufbarWortlaut l1 = .ja ∧ widerrufbarWortlaut l2 = .nein :=
  ⟨l.verfeinere true, l.verfeinere false,
   l.verfeinere_verfeinert true, l.verfeinere_verfeinert false,
   l.verfeinere_entschieden true, l.verfeinere_entschieden false,
   by rw [widerrufbarWortlaut_verfeinere_ja, ho]; rfl,
   by rw [widerrufbarWortlaut_verfeinere_nein, ho]; rfl⟩

/-- § 200 Abs 1 Z 5: Ein mündlicher Vertrag ist aus diesem Grund feststehend nur widerrufbar, wenn feststeht, dass seit der
    Rechtskraft nicht mehr als fünf Jahre verstrichen sind. -/
theorem muendlich_widerrufbar_nur_fuenf_jahre (l : WiderrufLage) (h : l.schriftlich = false) :
    Widerrufsgrund.nichtSchriftlich ∈ widerrufsgruende l ↔ l.nichtMehrAlsFuenfJahre = .ja := by
  cases hf : l.nichtMehrAlsFuenfJahre <;> simp [widerrufsgruende, WiderrufLage.z5Wertung, h, hf, Wertung.und, Wertung.ofBool]

/-- Ist die Entscheidung nicht bekannt, steht im Modell nie fest, dass die fünf Jahre eingehalten sind, für jeden Kalender. -/
theorem fuenf_jahre_ohne_entscheidung_nie_ja (k : Fristkalender) (r a : Datum) (m : Bool) :
    fuenfJahreEingehalten k r a none m ≠ .ja := by
  unfold fuenfJahreEingehalten
  cases h : inFristMitHemmung k (Datum.plusJahre r 5) a m <;> simp [h]

/-- Beispiele zu den fünf Jahren. Rechtskraft am 10. Juni 2020, Ende am Dienstag, 10. Juni 2025: Antrag und Entscheidung spätestens
    an diesem Tag `ja`; Entscheidung am 11. oder nicht bekannt `offen`; Antrag am 11. `nein`, mit behaupteter Hemmung `offen`. Rechtskraft am
    14. Juni 2021, Ende am Sonntag, 14. Juni 2026: Antrag am Montag, 15. Juni, `offen`, am 16. `nein`. -/
theorem fuenf_jahre_beispiele :
    fuenfJahreEingehalten (argKalender .offen) ⟨2020, 6, 10⟩ ⟨2025, 3, 3⟩ (some ⟨2025, 6, 10⟩) false = .ja ∧
    fuenfJahreEingehalten (argKalender .offen) ⟨2020, 6, 10⟩ ⟨2025, 6, 10⟩ (some ⟨2025, 6, 10⟩) false = .ja ∧
    fuenfJahreEingehalten (argKalender .offen) ⟨2020, 6, 10⟩ ⟨2025, 6, 10⟩ (some ⟨2025, 6, 11⟩) false = .offen ∧
    fuenfJahreEingehalten (argKalender .offen) ⟨2020, 6, 10⟩ ⟨2025, 6, 10⟩ none false = .offen ∧
    fuenfJahreEingehalten (argKalender .offen) ⟨2020, 6, 10⟩ ⟨2025, 6, 11⟩ (some ⟨2025, 9, 1⟩) false = .nein ∧
    fuenfJahreEingehalten (argKalender .offen) ⟨2020, 6, 10⟩ ⟨2025, 6, 11⟩ (some ⟨2025, 9, 1⟩) true = .offen ∧
    fuenfJahreEingehalten (argKalender .offen) ⟨2021, 6, 14⟩ ⟨2026, 6, 15⟩ (some ⟨2026, 6, 15⟩) false = .offen ∧
    fuenfJahreEingehalten (argKalender .offen) ⟨2021, 6, 14⟩ ⟨2026, 6, 16⟩ none false = .nein := by
  decide +kernel

/-- § 200 Abs 1 Z 3: Wurde das Wahlkind von mehreren Personen angenommen, die keine Paarbeziehung haben,
    ist die Bewilligung feststehend zu widerrufen (`Wertung.ja`, auch bei offenem `namensOderSchein`;
    Wortlaut und Lesart stimmen hier überein). -/
theorem ohne_paarbeziehung_widerrufbar (l : WiderrufLage) (h1 : l.mehrAlsEineAnnehmende = true)
    (h2 : l.beziehung = .keine) : widerrufbar l = .ja := by
  have hm : Widerrufsgrund.mehrereNichtVerheiratet ∈ widerrufsgruende l := by
    simp [widerrufsgruende, z3Lesart, h1, h2]
  unfold widerrufbar
  cases hl : widerrufsgruende l with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- Der Unterschied zwischen Wortlaut und Lesart am Beispiel: Zwei Lebensgefährten haben gemeinsam
    angenommen. Nach dem reinen Wortlaut von § 200 Abs 1 Z 3 wäre die Bewilligung zu widerrufen, nach der
    Lesart des Modells nicht (eine Entscheidung dazu gibt es nicht). -/
theorem lebensgefaehrten_wortlaut_ne_lesart :
    widerrufsgruendeWortlaut { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } ≠
      widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } := by decide

/-- § 200 Abs 3 Satz 1: Gegen einen gutgläubigen Dritten wirkt der Widerruf nicht. -/
theorem dritter_geschuetzt : widerrufGegenDritten true = false := by decide

/-- § 200 Abs 1 Z 1: Setzt der Annehmende nach Erlangung der Entscheidungsfähigkeit die Wahlkindschaft
    fort, entfällt dieser Grund; dann bleibt (ohne andere Gründe) kein Widerrufsgrund. -/
theorem fortsetzung_heilt (l : WiderrufLage) (h : l.annehmenderSetztFort = true) :
    Widerrufsgrund.annehmenderNichtEntscheidungsfaehig ∉ widerrufsgruende l := by
  simp [widerrufsgruende, h]

/-! ## Aufhebung (§ 201), Wirkungen (§ 202) und Unzulässigkeit sonstiger Gründe (§ 203) -/

/-- Die Gründe des § 201 Abs 1 Z 1 bis 4. -/
inductive Aufhebungsgrund where
  /-- Z 1: List oder Furcht, Antrag binnen Jahresfrist. -/
  | listOderFurcht
  /-- Z 2: von Amts wegen, Wohl des Wahlkindes ernstlich gefährdet. -/
  | wohlGefaehrdet
  /-- Z 3: Antrag des Wahlkindes nach Auflösung der Ehe oder Partnerschaft oder dem Tod. -/
  | antragWahlkindNachEreignis
  /-- Z 4: gemeinsamer Antrag von Wahlelternteil und Wahlkind. -/
  | gemeinsamerAntrag
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen für die Aufhebung (§ 201 Abs 1 ABGB). -/
structure AufhebungLage where
  /-- Z 1: Die Erklärung wurde durch List oder ungerechte und gegründete Furcht veranlasst
      (gerichtliche Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  listOderFurcht : Wertung := .offen
  /-- Z 1: Der Antrag wurde binnen Jahresfrist nach Entdeckung der Täuschung oder Wegfall der Zwangslage gestellt (zu berechnen mit
      `antragBinnenJahresfrist`; Voreinstellung `Wertung.offen`). -/
  antragInJahresfrist : Wertung := .offen
  /-- Z 1: Der Betroffene hat die Aufhebung beantragt (Verfahrenstatsache, streng `false`). -/
  antragGestellt : Bool := false
  /-- Z 2: Die Aufrechterhaltung würde das Wohl des minderjährigen oder nicht entscheidungsfähigen
      Wahlkindes ernstlich gefährden (gerichtliche Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  wohlErnstlichGefaehrdet : Wertung := .offen
  /-- Z 3: Auflösung oder Nichtigerklärung der Ehe oder der Partnerschaft oder Tod des Wahlelternteils
      (Ereignistatsache, streng `false`). -/
  ereignis : Bool := false
  /-- Z 3: Das Wahlkind hat die Aufhebung beantragt (Verfahrenstatsache, streng `false`). -/
  antragWahlkind : Bool := false
  /-- Z 3: Die Aufhebung dient dem Wohl des Wahlkindes (gerichtliche Wertung, Voreinstellung
      `Wertung.offen`, AP 177). -/
  dientWohlDesWahlkindes : Wertung := .offen
  /-- Z 3: Die Aufhebung widerspricht einem gerechtfertigten Anliegen des betroffenen Wahlelternteils
      (gerichtliche Wertung, Voreinstellung `Wertung.offen`, AP 177). -/
  widerspricht : Wertung := .offen
  /-- Z 4: Wahlelternteil und Wahlkind beantragen gemeinsam die Aufhebung (Verfahrenstatsache, streng `false`). -/
  beideBeantragen : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `AufhebungLage`. -/
def AufhebungLage.Verfeinert (l l' : AufhebungLage) : Prop :=
  Wertung.Verfeinert l.listOderFurcht l'.listOderFurcht ∧
  Wertung.Verfeinert l.antragInJahresfrist l'.antragInJahresfrist ∧
  l.antragGestellt = l'.antragGestellt ∧
  Wertung.Verfeinert l.wohlErnstlichGefaehrdet l'.wohlErnstlichGefaehrdet ∧
  l.ereignis = l'.ereignis ∧
  l.antragWahlkind = l'.antragWahlkind ∧
  Wertung.Verfeinert l.dientWohlDesWahlkindes l'.dientWohlDesWahlkindes ∧
  Wertung.Verfeinert l.widerspricht l'.widerspricht ∧
  l.beideBeantragen = l'.beideBeantragen

/-- Alle Wertungsfelder einer `AufhebungLage` sind entschieden. -/
def AufhebungLage.entschieden (l : AufhebungLage) : Prop :=
  l.listOderFurcht ≠ .offen ∧
  l.antragInJahresfrist ≠ .offen ∧
  l.wohlErnstlichGefaehrdet ≠ .offen ∧
  l.dientWohlDesWahlkindes ≠ .offen ∧
  l.widerspricht ≠ .offen

/-- § 201 Abs 1 Z 1: Wurde die Aufhebung binnen Jahresfrist nach dem Tag `entdeckung` (Entdeckung der Täuschung oder Wegfall der
    Zwangslage) beantragt? Ein Ende an einem Samstag, Sonntag oder Feiertag rückt (Folgerung, siehe Kopf). `hemmungBehauptet`: Eine
    Hemmung oder Unterbrechung ist behauptet; dann ist eine sonst abgelaufene Frist `offen`. -/
def antragBinnenJahresfrist (k : Fristkalender) (entdeckung antrag : Datum) (hemmungBehauptet : Bool) : Wertung :=
  inFristMitHemmung k (Datum.plusJahre entdeckung 1) antrag hemmungBehauptet

/-- § 201 Abs 1 Z 1 ABGB als Kleene-Wertung: Ohne Antrag oder nach Ablauf der Jahresfrist steht
    `Wertung.nein` auch bei offenem `listOderFurcht` fest. -/
def AufhebungLage.z1Wertung (l : AufhebungLage) : Wertung :=
  Wertung.und (Wertung.ofBool l.antragGestellt) (Wertung.und l.antragInJahresfrist l.listOderFurcht)

/-- § 201 Abs 1 Z 2 ABGB als Kleene-Wertung. -/
def AufhebungLage.z2Wertung (l : AufhebungLage) : Wertung := l.wohlErnstlichGefaehrdet

/-- § 201 Abs 1 Z 3 ABGB als Kleene-Wertung: Ohne Ereignis oder Antrag des Wahlkindes steht `Wertung.nein`
    auch bei offenen Wertungen fest. -/
def AufhebungLage.z3Wertung (l : AufhebungLage) : Wertung :=
  Wertung.und (Wertung.ofBool (l.ereignis && l.antragWahlkind))
    (Wertung.und l.dientWohlDesWahlkindes (Wertung.nicht l.widerspricht))

/-- § 201 Abs 1 Z 4 ABGB als Kleene-Wertung. -/
def AufhebungLage.z4Wertung (l : AufhebungLage) : Wertung :=
  Wertung.ofBool l.beideBeantragen

/-- § 201 Abs 1 ABGB: Alle feststehend erfüllten Aufhebungsgründe. -/
def aufhebungsgruende (l : AufhebungLage) : List Aufhebungsgrund :=
  (if l.z1Wertung == .ja then [Aufhebungsgrund.listOderFurcht] else []) ++
  (if l.z2Wertung == .ja then [Aufhebungsgrund.wohlGefaehrdet] else []) ++
  (if l.z3Wertung == .ja then [Aufhebungsgrund.antragWahlkindNachEreignis] else []) ++
  (if l.z4Wertung == .ja then [Aufhebungsgrund.gemeinsamerAntrag] else [])

/-- § 201 Abs 1 ABGB: Alle offenen Aufhebungsgründe (Wertungspunkte, deren Erfüllung noch offen ist). -/
def offeneAufhebungsgruende (l : AufhebungLage) : List Aufhebungsgrund :=
  (if l.z1Wertung == .offen then [Aufhebungsgrund.listOderFurcht] else []) ++
  (if l.z2Wertung == .offen then [Aufhebungsgrund.wohlGefaehrdet] else []) ++
  (if l.z3Wertung == .offen then [Aufhebungsgrund.antragWahlkindNachEreignis] else [])

/-- Ist die Wahlkindschaft aufzuheben (dreiwertig, AP 177)? Jeder feststehende Grund liefert `Wertung.ja`,
    auch wenn andere Wertungen offen sind; ohne feststehenden Grund liefert mindestens ein offener Grund
    `Wertung.offen`, sonst `Wertung.nein`. -/
def aufhebbar (l : AufhebungLage) : Wertung :=
  if !(aufhebungsgruende l).isEmpty then .ja
  else if !(offeneAufhebungsgruende l).isEmpty then .offen
  else .nein

/-- § 201 Abs 2 ABGB: Besteht die Wahlkindschaft gegenüber einem Wahlvater und einer Wahlmutter, so ist
    die Aufhebung nur beiden gegenüber zulässig; gegenüber nur einem von ihnen allein nur bei Auflösung
    oder Nichtigerklärung ihrer Ehe. -/
def aufhebungZulaessigGegenueber (zweiWahleltern gegenNurEinen eheAufgeloest : Bool) : Bool :=
  !(zweiWahleltern && gegenNurEinen) || eheAufgeloest

/-- § 203 ABGB: Zulässig ist nur, was einen Grund der §§ 200, 201 hat (Kleene-„oder“ aus `widerrufbar`
    und `aufhebbar`, AP 177). -/
def beendigungZulaessig (w : WiderrufLage) (a : AufhebungLage) : Wertung :=
  Wertung.oder (widerrufbar w) (aufhebbar a)

/-- Hilfssatz: `aufhebbar` ist exakt die Kleene-Disjunktion von Z 1 bis Z 4. -/
theorem aufhebbar_eq_kleene (l : AufhebungLage) :
    aufhebbar l =
      Wertung.oder l.z1Wertung (Wertung.oder l.z2Wertung (Wertung.oder l.z3Wertung l.z4Wertung)) := by
  unfold aufhebbar aufhebungsgruende offeneAufhebungsgruende AufhebungLage.z4Wertung
  cases l.z1Wertung <;> cases l.z2Wertung <;> cases l.z3Wertung <;> cases l.beideBeantragen <;> rfl

/-- **Satz (Verhaltenserhalt, `aufhebbar`, AP 177):** Sind alle fünf Wertungsfelder entschieden, gibt es
    keinen offenen Aufhebungsgrund und `aufhebbar` entspricht exakt der früheren Bool-Logik. -/
theorem aufhebbar_entschieden (l : AufhebungLage) (b1 b2 b3 b4 b5 : Bool)
    (h1 : l.listOderFurcht = Wertung.ofBool b1) (h2 : l.wohlErnstlichGefaehrdet = Wertung.ofBool b2)
    (h3 : l.dientWohlDesWahlkindes = Wertung.ofBool b3) (h4 : l.widerspricht = Wertung.ofBool b4)
    (h5 : l.antragInJahresfrist = Wertung.ofBool b5) :
    offeneAufhebungsgruende l = [] ∧
    aufhebbar l = Wertung.ofBool !(aufhebungsgruende l).isEmpty ∧
    aufhebungsgruende l =
      ((if b1 && l.antragGestellt && b5
        then [Aufhebungsgrund.listOderFurcht] else []) ++
       (if b2 then [Aufhebungsgrund.wohlGefaehrdet] else []) ++
       (if l.ereignis && l.antragWahlkind && b3 && !b4
        then [Aufhebungsgrund.antragWahlkindNachEreignis] else []) ++
       (if l.beideBeantragen then [Aufhebungsgrund.gemeinsamerAntrag] else [])) := by
  have hz1 : l.z1Wertung = Wertung.ofBool (b1 && l.antragGestellt && b5) := by
    unfold AufhebungLage.z1Wertung
    rw [h1, h5]
    cases b1 <;> cases l.antragGestellt <;> cases b5 <;> rfl
  have hz2 : l.z2Wertung = Wertung.ofBool b2 := by unfold AufhebungLage.z2Wertung; exact h2
  have hz3 : l.z3Wertung = Wertung.ofBool (l.ereignis && l.antragWahlkind && b3 && !b4) := by
    unfold AufhebungLage.z3Wertung
    rw [h3, h4]
    cases l.ereignis <;> cases l.antragWahlkind <;> cases b3 <;> cases b4 <;> rfl
  have ho : offeneAufhebungsgruende l = [] := by
    unfold offeneAufhebungsgruende
    rw [hz1, hz2, hz3]
    cases (b1 && l.antragGestellt && b5) <;>
      cases b2 <;> cases (l.ereignis && l.antragWahlkind && b3 && !b4) <;> rfl
  refine ⟨ho, ?_, ?_⟩
  · unfold aufhebbar
    rw [ho]
    cases (aufhebungsgruende l).isEmpty <;> rfl
  · unfold aufhebungsgruende AufhebungLage.z4Wertung
    rw [hz1, hz2, hz3]
    cases (b1 && l.antragGestellt && b5) <;>
      cases b2 <;> cases (l.ereignis && l.antragWahlkind && b3 && !b4) <;>
      cases l.beideBeantragen <;> rfl

/-- **Satz (Monotonie, `aufhebbar`, AP 177).** -/
theorem aufhebbar_monoton {l l' : AufhebungLage} (h : l.Verfeinert l') :
    Wertung.Verfeinert (aufhebbar l) (aufhebbar l') := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  rw [aufhebbar_eq_kleene l, aufhebbar_eq_kleene l']
  have hz1 : Wertung.Verfeinert l.z1Wertung l'.z1Wertung := by
    unfold AufhebungLage.z1Wertung
    rw [← h3]
    exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h2 h1)
  have hz3 : Wertung.Verfeinert l.z3Wertung l'.z3Wertung := by
    unfold AufhebungLage.z3Wertung
    rw [← h5, ← h6]
    exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h7 (Wertung.nicht_mono h8))
  have hz4 : Wertung.Verfeinert l.z4Wertung l'.z4Wertung := by
    unfold AufhebungLage.z4Wertung; rw [← h9]; exact Wertung.verfeinert_refl _
  exact Wertung.oder_mono hz1 (Wertung.oder_mono h4 (Wertung.oder_mono hz3 hz4))

/-- **Satz (bestimmt bleibt bestimmt, `aufhebbar`, AP 177).** -/
theorem aufhebbar_bestimmt_bleibt {l l' : AufhebungLage} (h : l.Verfeinert l')
    (hb : aufhebbar l ≠ .offen) : aufhebbar l' = aufhebbar l :=
  (Wertung.gleich_wenn_bestimmt (aufhebbar_monoton h) hb).symm

/-- **Satz (Monotonie feststehender Aufhebungsgründe, AP 177).** -/
theorem aufhebungsgruende_monoton {l l' : AufhebungLage} (h : l.Verfeinert l') {g : Aufhebungsgrund}
    (hg : g ∈ aufhebungsgruende l) : g ∈ aufhebungsgruende l' := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  have hz1 : Wertung.Verfeinert l.z1Wertung l'.z1Wertung := by
    unfold AufhebungLage.z1Wertung; rw [← h3]
    exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h2 h1)
  have hz2 : Wertung.Verfeinert l.z2Wertung l'.z2Wertung := h4
  have hz3 : Wertung.Verfeinert l.z3Wertung l'.z3Wertung := by
    unfold AufhebungLage.z3Wertung; rw [← h5, ← h6]
    exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono h7 (Wertung.nicht_mono h8))
  have hz4 : l'.z4Wertung = l.z4Wertung := by unfold AufhebungLage.z4Wertung; rw [← h9]
  unfold aufhebungsgruende at hg ⊢
  rw [hz4]
  simp only [List.mem_append] at hg ⊢
  rcases hg with ((hg1 | hg2) | hg3) | hg4
  · left; left; left
    cases ha : l.z1Wertung <;> cases hb : l'.z1Wertung <;> simp_all [Wertung.Verfeinert]
  · left; left; right
    cases ha : l.z2Wertung <;> cases hb : l'.z2Wertung <;> simp_all [Wertung.Verfeinert]
  · left; right
    cases ha : l.z3Wertung <;> cases hb : l'.z3Wertung <;> simp_all [Wertung.Verfeinert]
  · right; exact hg4

/-- Hilfsfunktion zur konstruktiven Verfeinerung einer `AufhebungLage`. -/
private def AufhebungLage.verfeinere (l : AufhebungLage) (pos : Bool) : AufhebungLage :=
  let wPos : Wertung := if pos then .ja else .nein
  let wNeg : Wertung := if pos then .nein else .ja
  { l with
    listOderFurcht := entscheideWertung l.listOderFurcht wPos
    antragInJahresfrist := entscheideWertung l.antragInJahresfrist wPos
    wohlErnstlichGefaehrdet := entscheideWertung l.wohlErnstlichGefaehrdet wPos
    dientWohlDesWahlkindes := entscheideWertung l.dientWohlDesWahlkindes wPos
    widerspricht := entscheideWertung l.widerspricht wNeg }

private theorem AufhebungLage.verfeinere_verfeinert (l : AufhebungLage) (pos : Bool) :
    l.Verfeinert (l.verfeinere pos) :=
  ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, rfl, entscheideWertung_verfeinert _ _,
   rfl, rfl, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, rfl⟩

private theorem AufhebungLage.verfeinere_entschieden (l : AufhebungLage) (pos : Bool) :
    (l.verfeinere pos).entschieden := by
  have hwPos : (if pos then Wertung.ja else Wertung.nein) ≠ .offen := by cases pos <;> decide
  have hwNeg : (if pos then Wertung.nein else Wertung.ja) ≠ .offen := by cases pos <;> decide
  exact ⟨entscheideWertung_ne_offen _ _ hwPos, entscheideWertung_ne_offen _ _ hwPos, entscheideWertung_ne_offen _ _ hwPos,
    entscheideWertung_ne_offen _ _ hwPos, entscheideWertung_ne_offen _ _ hwNeg⟩

private theorem aufhebbar_verfeinere_ja (l : AufhebungLage) :
    aufhebbar (l.verfeinere true) = entscheideWertung (aufhebbar l) .ja := by
  rw [aufhebbar_eq_kleene (l.verfeinere true), aufhebbar_eq_kleene l]
  have hz1 : (l.verfeinere true).z1Wertung = entscheideWertung l.z1Wertung .ja := by
    unfold AufhebungLage.z1Wertung AufhebungLage.verfeinere
    simp only [↓reduceIte]
    rw [entscheideWertung_und_ja, entscheideWertung_ofBool, entscheideWertung_und_ja]
  have hz2 : (l.verfeinere true).z2Wertung = entscheideWertung l.z2Wertung .ja := rfl
  have hz3 : (l.verfeinere true).z3Wertung = entscheideWertung l.z3Wertung .ja := by
    unfold AufhebungLage.z3Wertung AufhebungLage.verfeinere
    simp only [↓reduceIte]
    rw [entscheideWertung_und_ja, entscheideWertung_ofBool,
        entscheideWertung_und_ja, entscheideWertung_nicht_ja]
  have hz4 : (l.verfeinere true).z4Wertung = entscheideWertung l.z4Wertung .ja := by
    unfold AufhebungLage.z4Wertung AufhebungLage.verfeinere
    exact (entscheideWertung_ofBool _ _).symm
  rw [hz1, hz2, hz3, hz4, entscheideWertung_oder_ja, entscheideWertung_oder_ja, entscheideWertung_oder_ja]

private theorem aufhebbar_verfeinere_nein (l : AufhebungLage) :
    aufhebbar (l.verfeinere false) = entscheideWertung (aufhebbar l) .nein := by
  rw [aufhebbar_eq_kleene (l.verfeinere false), aufhebbar_eq_kleene l]
  have hz1 : (l.verfeinere false).z1Wertung = entscheideWertung l.z1Wertung .nein := by
    unfold AufhebungLage.z1Wertung AufhebungLage.verfeinere
    simp only [Bool.false_eq_true, ↓reduceIte]
    rw [entscheideWertung_und_nein, entscheideWertung_ofBool, entscheideWertung_und_nein]
  have hz2 : (l.verfeinere false).z2Wertung = entscheideWertung l.z2Wertung .nein := rfl
  have hz3 : (l.verfeinere false).z3Wertung = entscheideWertung l.z3Wertung .nein := by
    unfold AufhebungLage.z3Wertung AufhebungLage.verfeinere
    simp only [Bool.false_eq_true, ↓reduceIte]
    rw [entscheideWertung_und_nein, entscheideWertung_ofBool,
        entscheideWertung_und_nein, entscheideWertung_nicht_nein]
  have hz4 : (l.verfeinere false).z4Wertung = entscheideWertung l.z4Wertung .nein := by
    unfold AufhebungLage.z4Wertung AufhebungLage.verfeinere
    exact (entscheideWertung_ofBool _ _).symm
  rw [hz1, hz2, hz3, hz4, entscheideWertung_oder_nein, entscheideWertung_oder_nein, entscheideWertung_oder_nein]

/-- **Satz (Exaktheit, `aufhebbar`, AP 177):** Liefert `aufhebbar l` `Wertung.offen`, so existieren zwei
    vollständig entschiedene Verfeinerungen mit Ergebnis `Wertung.ja` und `Wertung.nein`. -/
theorem aufhebbar_exakt (l : AufhebungLage) (ho : aufhebbar l = .offen) :
    ∃ l1 l2 : AufhebungLage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ l1.entschieden ∧ l2.entschieden ∧
      aufhebbar l1 = .ja ∧ aufhebbar l2 = .nein :=
  ⟨l.verfeinere true, l.verfeinere false,
   l.verfeinere_verfeinert true, l.verfeinere_verfeinert false,
   l.verfeinere_entschieden true, l.verfeinere_entschieden false,
   by rw [aufhebbar_verfeinere_ja, ho]; rfl,
   by rw [aufhebbar_verfeinere_nein, ho]; rfl⟩

/-- **Satz (Verhaltenserhalt, `beendigungZulaessig`, AP 177).** -/
theorem beendigungZulaessig_entschieden (w : WiderrufLage) (a : AufhebungLage)
    (bw bw5 b1 b2 b3 b4 b5 : Bool)
    (hw : w.namensOderSchein = Wertung.ofBool bw) (hw5 : w.nichtMehrAlsFuenfJahre = Wertung.ofBool bw5)
    (h1 : a.listOderFurcht = Wertung.ofBool b1) (h2 : a.wohlErnstlichGefaehrdet = Wertung.ofBool b2)
    (h3 : a.dientWohlDesWahlkindes = Wertung.ofBool b3) (h4 : a.widerspricht = Wertung.ofBool b4)
    (h5 : a.antragInJahresfrist = Wertung.ofBool b5) :
    beendigungZulaessig w a =
      Wertung.ofBool (!(widerrufsgruende w).isEmpty || !(aufhebungsgruende a).isEmpty) := by
  unfold beendigungZulaessig
  rw [(widerrufbar_entschieden w bw bw5 hw hw5).2, (aufhebbar_entschieden a b1 b2 b3 b4 b5 h1 h2 h3 h4 h5).2.1,
    (Wertung.bool_vertraeglich _ _).2.1]

/-- **Satz (Monotonie, `beendigungZulaessig`, AP 177).** -/
theorem beendigungZulaessig_monoton {w w' : WiderrufLage} {a a' : AufhebungLage}
    (hw : w.Verfeinert w') (ha : a.Verfeinert a') :
    Wertung.Verfeinert (beendigungZulaessig w a) (beendigungZulaessig w' a') :=
  Wertung.oder_mono (widerrufbar_monoton hw) (aufhebbar_monoton ha)

/-- **Satz (bestimmt bleibt bestimmt, `beendigungZulaessig`, AP 177).** -/
theorem beendigungZulaessig_bestimmt_bleibt {w w' : WiderrufLage} {a a' : AufhebungLage}
    (hw : w.Verfeinert w') (ha : a.Verfeinert a') (hb : beendigungZulaessig w a ≠ .offen) :
    beendigungZulaessig w' a' = beendigungZulaessig w a :=
  (Wertung.gleich_wenn_bestimmt (beendigungZulaessig_monoton hw ha) hb).symm

/-- **Satz (Exaktheit, `beendigungZulaessig`, AP 177):** Liefert `beendigungZulaessig w a` `Wertung.offen`,
    so existieren zwei vollständig entschiedene Verfeinerungspaare mit Ergebnis `Wertung.ja` und `Wertung.nein`. -/
theorem beendigungZulaessig_exakt (w : WiderrufLage) (a : AufhebungLage)
    (ho : beendigungZulaessig w a = .offen) :
    ∃ w1 w2 : WiderrufLage, ∃ a1 a2 : AufhebungLage,
      w.Verfeinert w1 ∧ w.Verfeinert w2 ∧ a.Verfeinert a1 ∧ a.Verfeinert a2 ∧
      w1.entschieden ∧ w2.entschieden ∧ a1.entschieden ∧ a2.entschieden ∧
      beendigungZulaessig w1 a1 = .ja ∧ beendigungZulaessig w2 a2 = .nein :=
  ⟨w.verfeinere true, w.verfeinere false, a.verfeinere true, a.verfeinere false,
   w.verfeinere_verfeinert true, w.verfeinere_verfeinert false,
   a.verfeinere_verfeinert true, a.verfeinere_verfeinert false,
   w.verfeinere_entschieden true, w.verfeinere_entschieden false,
   a.verfeinere_entschieden true, a.verfeinere_entschieden false,
   by unfold beendigungZulaessig at ho ⊢
      rw [widerrufbar_verfeinere_ja, aufhebbar_verfeinere_ja, ← entscheideWertung_oder_ja, ho]; rfl,
   by unfold beendigungZulaessig at ho ⊢
      rw [widerrufbar_verfeinere_nein, aufhebbar_verfeinere_nein, ← entscheideWertung_oder_nein, ho]; rfl⟩

/-- § 201 Abs 1 Z 4: Beantragen Wahlelternteil und Wahlkind gemeinsam die Aufhebung, ist die
    Wahlkindschaft feststehend aufzuheben (`Wertung.ja`), auch wenn andere Wertungen offen sind. -/
theorem gemeinsamer_antrag_hebt_auf (l : AufhebungLage) (h : l.beideBeantragen = true) :
    aufhebbar l = .ja := by
  have hm : Aufhebungsgrund.gemeinsamerAntrag ∈ aufhebungsgruende l := by
    simp [aufhebungsgruende, AufhebungLage.z4Wertung, Wertung.ofBool, h]
  unfold aufhebbar
  cases hl : aufhebungsgruende l with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- Beispiele zur Jahresfrist. Entdeckung am 9. Juni 2025, Ende am Dienstag, 9. Juni 2026: an diesem Tag `ja`, am 10. `nein`, mit behaupteter
    Hemmung `offen`. Entdeckung am 9. Mai 2026, Ende am Sonntag, 9. Mai 2027: am Montag `ja`, am Dienstag `nein`. Entdeckung am 26. März
    2026, Ende am Karfreitag, 26. März 2027: am Dienstag nach Ostern, 30. März, `offen`. -/
theorem jahresfrist_beispiele :
    antragBinnenJahresfrist (argKalender .offen) ⟨2025, 6, 9⟩ ⟨2026, 6, 9⟩ false = .ja ∧
    antragBinnenJahresfrist (argKalender .offen) ⟨2025, 6, 9⟩ ⟨2026, 6, 10⟩ false = .nein ∧
    antragBinnenJahresfrist (argKalender .offen) ⟨2025, 6, 9⟩ ⟨2026, 6, 10⟩ true = .offen ∧
    antragBinnenJahresfrist (argKalender .offen) ⟨2026, 5, 9⟩ ⟨2027, 5, 10⟩ false = .ja ∧
    antragBinnenJahresfrist (argKalender .offen) ⟨2026, 5, 9⟩ ⟨2027, 5, 11⟩ false = .nein ∧
    antragBinnenJahresfrist (argKalender .offen) ⟨2026, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen := by
  decide +kernel

/-- § 201 Abs 2: Gegenüber einem von zwei Wahleltern allein nur bei aufgelöster Ehe zulässig. -/
theorem aufhebung_nur_gegen_beide :
    aufhebungZulaessigGegenueber true true false = false ∧
    aufhebungZulaessigGegenueber true true true = true ∧
    aufhebungZulaessigGegenueber true false false = true ∧
    aufhebungZulaessigGegenueber false true false = true := by decide

/-- § 203: Ohne einen feststehenden oder offenen Widerrufs- und Aufhebungsgrund ist die Beendigung
    feststehend unzulässig (`Wertung.nein`). -/
theorem ohne_grund_unzulaessig (w : WiderrufLage) (a : AufhebungLage)
    (hw : widerrufsgruende w = []) (hwo : offeneWiderrufsgruende w = [])
    (ha : aufhebungsgruende a = []) (hao : offeneAufhebungsgruende a = []) :
    beendigungZulaessig w a = .nein := by
  simp [beendigungZulaessig, widerrufbar, aufhebbar, hw, hwo, ha, hao, Wertung.oder]

/-- Mit allen Wertungen offen ist `beendigungZulaessig {} {}` ehrlich `Wertung.offen`; erst wenn die
    amtswegigen bzw. antragsunabhängigen Wertungen (`namensOderSchein` und `wohlErnstlichGefaehrdet`)
    verneint sind, steht `Wertung.nein` fest (auch bei offenem `listOderFurcht`, `dientWohlDesWahlkindes`
    und `widerspricht`, weil kein Antrag gestellt ist). -/
example : beendigungZulaessig {} {} = .offen ∧
    beendigungZulaessig { namensOderSchein := .nein } { wohlErnstlichGefaehrdet := .nein } = .nein := by
  decide

/-! ### Wirkungen der Aufhebung (§ 202) -/

/-- Welche Beziehungen bestehen (familienrechtlich) noch. -/
structure Beziehungen where
  /-- Zu den Wahleltern (und deren Nachkommen). -/
  wahl : Bool
  /-- Zur leiblichen Mutter (und ihren Verwandten). -/
  mutter : Bool
  /-- Zum leiblichen Vater (und seinen Verwandten). -/
  vater : Bool
  deriving DecidableEq, Repr

/-- Die Beziehungen nach der Annahme (§ 197): zu den Wahleltern, und zu den leiblichen Eltern, soweit
    nicht erloschen. -/
def nachAnnahme (art : Annahmeart) : Beziehungen :=
  ⟨true, !(erloschen art).mutter, !(erloschen art).vater⟩

/-- § 202 Abs 1 und 2 ABGB: Mit der Rechtskraft der Aufhebung erlöschen die Beziehungen zu den Wahleltern
    und die nach § 197 erloschenen Beziehungen zu den leiblichen Eltern leben wieder auf. -/
def nachAufhebung (art : Annahmeart) (b : Beziehungen) : Beziehungen :=
  ⟨false, b.mutter || (erloschen art).mutter, b.vater || (erloschen art).vater⟩

/-- Nach der Aufhebung bestehen zu beiden leiblichen Eltern wieder Beziehungen und keine zu den
    Wahleltern, bei jeder Annahmeart. -/
theorem aufhebung_stellt_leibliche_her (art : Annahmeart) :
    nachAufhebung art (nachAnnahme art) = ⟨false, true, true⟩ := by
  cases art with
  | ehegattenGemeinsam => rfl
  | einzelnerWahlvater a => cases a <;> rfl
  | einzelneWahlmutter a => cases a <;> rfl
  | partnerKind e => cases e <;> rfl

example : (nachAnnahme .ehegattenGemeinsam) = ⟨true, false, false⟩ := by decide
example : (nachAnnahme (.partnerKind .vater)) = ⟨true, true, false⟩ := by decide

/-! ## Beispiele (Nicht-Leerheit) -/

example : widerrufsgruende {} = [] := by decide
example : offeneWiderrufsgruende {} = [.namensOderScheinabsicht] := by decide
example : widerrufbar {} = .offen := by decide
example : widerrufbar { namensOderSchein := .nein } = .nein := by decide
example : widerrufsgruende { annehmenderNichtEntscheidungsfaehig := true } =
    [.annehmenderNichtEntscheidungsfaehig] := by decide
example : widerrufbar { annehmenderNichtEntscheidungsfaehig := true } = .ja := by decide
example : widerrufsgruende { annehmenderNichtEntscheidungsfaehig := true, annehmenderSetztFort := true } = [] := by
  decide
example : widerrufsgruende { wahlkindNichtEntscheidungsfaehigSelbst := true } =
    [.wahlkindNichtEntscheidungsfaehig] := by decide
example : widerrufsgruende { wahlkindNichtEntscheidungsfaehigSelbst := true, nachtraeglichZugestimmt := true } =
    [] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .keine } =
    [.mehrereNichtVerheiratet] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true } = [] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } = [] := by decide
example : widerrufsgruende { mehrAlsEineAnnehmende := true, beziehung := .eingetragenePartner } = [] := by decide
example : widerrufsgruendeWortlaut { mehrAlsEineAnnehmende := true, beziehung := .lebensgefaehrten } =
    [.mehrereNichtVerheiratet] := by decide
example : widerrufsgruende { namensOderSchein := .ja } = [.namensOderScheinabsicht] := by decide
example : widerrufsgruende { schriftlich := false, nichtMehrAlsFuenfJahre := .ja } = [.nichtSchriftlich] := by decide
example : widerrufbar { schriftlich := false, nichtMehrAlsFuenfJahre := .nein, namensOderSchein := .nein } = .nein := by decide
example : offeneWiderrufsgruende { schriftlich := false, namensOderSchein := .nein } = [.nichtSchriftlich] := by decide
example : widerrufbar { schriftlich := false, namensOderSchein := .nein } = .offen := by decide
example : Widerrufsgrund.nichtSchriftlich.vonAmtsWegen = false := by decide
example : Widerrufsgrund.namensOderScheinabsicht.vonAmtsWegen = true := by decide
example : gilt_als_aufhebung .nichtSchriftlich true true = true := by decide
example : gilt_als_aufhebung .namensOderScheinabsicht true true = false := by decide
example : widerrufGegenDritten false = true := by decide

example : aufhebungsgruende {} = [] := by decide
example : offeneAufhebungsgruende {} = [.wohlGefaehrdet] := by decide
example : aufhebbar {} = .offen := by decide
example : aufhebbar { wohlErnstlichGefaehrdet := .nein } = .nein := by decide
example : aufhebungsgruende { listOderFurcht := .ja, antragGestellt := true, antragInJahresfrist := .ja } =
    [.listOderFurcht] := by decide
example : aufhebungsgruende { listOderFurcht := .ja, antragGestellt := true, antragInJahresfrist := .nein } =
    [] := by decide
example : aufhebbar { antragGestellt := true, antragInJahresfrist := .ja, wohlErnstlichGefaehrdet := .nein } =
    .offen := by decide
example : aufhebbar { antragGestellt := true, antragInJahresfrist := .nein, wohlErnstlichGefaehrdet := .nein } =
    .nein := by decide
example : aufhebbar { antragGestellt := true, listOderFurcht := .ja, wohlErnstlichGefaehrdet := .nein } = .offen := by decide
example : aufhebungsgruende { wohlErnstlichGefaehrdet := .ja } = [.wohlGefaehrdet] := by decide
example : aufhebungsgruende
    { ereignis := true, antragWahlkind := true, dientWohlDesWahlkindes := .ja, widerspricht := .nein } =
    [.antragWahlkindNachEreignis] := by decide
example : aufhebbar
    { ereignis := true, antragWahlkind := true, dientWohlDesWahlkindes := .ja, wohlErnstlichGefaehrdet := .nein } =
    .offen := by decide
def aufhebungMitWiderspruch : AufhebungLage :=
  { ereignis := true, antragWahlkind := true, dientWohlDesWahlkindes := .ja, widerspricht := .ja,
    wohlErnstlichGefaehrdet := .nein }

example : aufhebungsgruende aufhebungMitWiderspruch = [] ∧ aufhebbar aufhebungMitWiderspruch = .nein := by decide
example : aufhebungsgruende { beideBeantragen := true } = [.gemeinsamerAntrag] := by decide
example : beendigungZulaessig { namensOderSchein := .ja } {} = .ja := by decide
example : beendigungZulaessig {} { beideBeantragen := true } = .ja := by decide

end AustrianLawLean.ABGB.AdoptionEnde
