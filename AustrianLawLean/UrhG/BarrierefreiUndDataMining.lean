import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Barrierefreie Kopien und Text- und Data-Mining (§§ 42d, 42h UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 42d (`NOR40204804`), § 42h (`NOR40241407`).

* **Barrierefrei (§ 42d):** Blinde und lesebehinderte Menschen und wer für sie handelt dürfen eine zugängliche Fassung machen, wenn die Person rechtmäßigen Zugang zum Werk hat. Befugte Stellen dürfen sie auch verbreiten, gegen einen Ausgleich an die Urheber.
* **Data-Mining (§ 42h):** Zur Forschung darf für Forschungseinrichtungen und Kulturerbe kopiert werden. Für den eigenen Gebrauch darf jeder kopieren, außer der Rechteinhaber hat das ausdrücklich und angemessen kenntlich ausgeschlossen (bei Internetinhalten etwa mit maschinenlesbaren Mitteln). Rechtmäßiger Zugang braucht es immer.
* **Verträge:** Die freie Nutzung nach § 42d Abs 4 und 5 und § 42h Abs 1 bis 4 kann vertraglich nicht abbedungen werden.
* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. § 42d gilt in dieser Fassung seit 12. Oktober 2018, § 42h seit 1. Jänner 2022. Ältere Fälle sind nicht geprüft; bei § 42h ist eine Nutzung vor 2022 `offen`.

## Zweifel

* **Angemessener Nutzungsvorbehalt (§ 42h Abs 6):** Ob ein Verbot „in angemessener Weise“ kenntlich gemacht ist, ist eine Wertung. Bei Internetinhalten nennt das Gesetz maschinenlesbare Mittel als Beispiel („etwa“).

## Nicht modelliert

* @nicht-modelliert 10001848/p42d/abs8/satz2: Bemessungsgesichtspunkte für die Höhe des Ausgleichs, ohne Rechenregel.
* @nicht-modelliert 10001848/p42h/abs2/satz2: Vermutung der Angemessenheit für anerkannte Sicherheitsvorkehrungen; steckt als Wertung `angemesseneSicherheit` in `speichernBleibtZulaessig`.
* @nicht-modelliert 10001848/p42h/abs5/satz2: Netz- und Datenbanksicherheit bleibt möglich, soweit notwendig; reine Wertung ohne eigene Merkmale.
* @nicht-modelliert 10001848/p42h/abs5/satz3: Vermutung der Angemessenheit für anerkannte Beschränkungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 42d, 42h UrhG: barrierefreie Kopie, befugte Stellen, Text und Data Mining, Nutzungsvorbehalt | `barrierefrei_beispiele`, `tdm_beispiele`

namespace AustrianLawLean.UrhG.BarrierefreiUndDataMining

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt nurUeberVerwertungsgesellschaft verguetungGeschuldet)

/-- § 42d Abs 1: Ist jemand seh- oder lesebehindert? Blind (Z 1), eine nicht ausgleichbare Seh-, Wahrnehmungs- oder Lesebehinderung, die das Lesen von Druckwerken wie ohne Beeinträchtigung verhindert (Z 2), oder eine körperliche Behinderung, die das Halten des Buchs oder das Bewegen der Augen zum Lesen verhindert (Z 3). Eines genügt.
    * @key 10001848/p42d/abs1/satz1
    * @key 10001848/p42d/abs1/z1
    * @key 10001848/p42d/abs1/z2
    * @key 10001848/p42d/abs1/z3 -/
def sehOderLesebehindert (blind sehOderLesebehinderungVerhindertLesen koerperlichVerhindertLesen : Wertung) : Wertung :=
  oder blind (oder sehOderLesebehinderungVerhindertLesen koerperlichVerhindertLesen)

/-- § 42d Abs 2: Befugte Stelle: entweder eine Organisation mit staatlicher Anerkennung, Befugnis oder Förderung, die gemeinnützig Ausbildung, Schulung und adaptiven Zugang bietet, oder eine öffentliche oder gemeinnützige Einrichtung, die solche Dienste als Kerntätigkeit anbietet.
    * @key 10001848/p42d/abs2 -/
def befugteStelle (anerkannteGemeinnuetzigeBildungsOrganisation oeffentlicheOderGemeinnuetzigeDienstEinrichtung : Wertung) : Wertung :=
  oder anerkannteGemeinnuetzigeBildungsOrganisation oeffentlicheOderGemeinnuetzigeDienstEinrichtung

/-- § 42d Abs 3: Ist es eine Kopie in barrierefreiem Format? Sie ermöglicht den Zugang ebenso leicht wie ohne Behinderung (Z 1), und das Werk war vorher als Buch, Zeitung, Zeitschrift, Schriftstück, Noten (auch als Hörbuch oder digital) rechtmäßig veröffentlicht oder zugänglich (Z 2). `nurAnderesWerk`: Die Nutzung betrifft ein anderes Werk (Abs 10), dann gilt nur Z 1.
    * @key 10001848/p42d/abs3/satz1
    * @key 10001848/p42d/abs3/z1
    * @key 10001848/p42d/abs3/z2 -/
def barrierefreieKopie (zugangWieOhneBehinderung schriftwerkOderNotenVeroeffentlicht : Wertung) (anderesWerk : Bool) : Wertung :=
  und zugangWieOhneBehinderung (if anderesWerk then ja else schriftwerkOderNotenVeroeffentlicht)

/-- § 42d Abs 4 und 10: Darf die behinderte Person oder wer in ihrem Namen handelt die Kopie machen? `behindert`: seh- oder lesebehindert oder eine vergleichbar erschwerende andere Behinderung (Abs 10).
    * @key 10001848/p42d/abs4
    * @key 10001848/p42d/abs10 -/
def eigeneBarrierefreieKopieGreift (behindert selbstOderInIhremNamen barrierefrei rechtmaessigerZugang ausschliesslichFuerDiePerson : Wertung) : Wertung :=
  allesErfuellt [behindert, selbstOderInIhremNamen, barrierefrei, rechtmaessigerZugang, ausschliesslichFuerDiePerson]

/-- Was eine befugte Stelle mit dem barrierefreien Exemplar tut. -/
inductive Handlung where
  /-- Herstellen (§ 42d Abs 5 Z 1). -/
  | herstellen
  /-- Verbreiten, senden, zur Verfügung stellen, wiedergeben, vortragen oder aufführen (Z 2). -/
  | weitergeben
  deriving DecidableEq, Repr

/-- § 42d Abs 5 und 10: Darf die befugte Stelle das? `rechtmaessigerZugang` zum Werk braucht sie zum Herstellen. `zugunstenBerechtigter`: Die Weitergabe geschieht zugunsten behinderter Menschen (bei Abs 10 auch vergleichbar erschwerend behinderter) oder befugter Stellen. `empfaengerImInlandEuEwr`: Diese sind auf Inland, EU und EWR beschränkt; bei anderen Behinderungen oder anderen Werken (Abs 10) entfällt das (`ohneStaatengrenze`).
    * @key 10001848/p42d/abs5/satz1
    * @key 10001848/p42d/abs5/z1
    * @key 10001848/p42d/abs5/z2 -/
def befugteStelleGreift (h : Handlung) (befugt barrierefrei rechtmaessigerZugang gemeinnuetzig zugunstenBerechtigter empfaengerImInlandEuEwr : Wertung) (ohneStaatengrenze : Bool) : Wertung :=
  match h with
  | .herstellen => allesErfuellt [befugt, barrierefrei, rechtmaessigerZugang]
  | .weitergeben => allesErfuellt [befugt, barrierefrei, gemeinnuetzig, zugunstenBerechtigter, if ohneStaatengrenze then ja else empfaengerImInlandEuEwr]

/-- § 42d Abs 6: Hat die Stelle, die grenzüberschreitend weitergibt, die nötigen Verfahren? Alle vier Punkte.
    * @key 10001848/p42d/abs6/satz1
    * @key 10001848/p42d/abs6/z1
    * @key 10001848/p42d/abs6/z2
    * @key 10001848/p42d/abs6/z3
    * @key 10001848/p42d/abs6/z4 -/
def verfahrenEingerichtet (nurBerechtigteBeliefert unbefugterNutzungEntgegengewirkt sorgfaltUndAufzeichnungen informationVeroeffentlicht : Wertung) : Wertung :=
  allesErfuellt [nurBerechtigteBeliefert, unbefugterNutzungEntgegengewirkt, sorgfaltUndAufzeichnungen, informationVeroeffentlicht]

/-- Wer Auskunft verlangen kann (§ 42d Abs 7). -/
inductive Anfragender where
  | behinderterMensch | befugteStelle | rechteinhaber | andere
  deriving DecidableEq, Repr

/-- § 42d Abs 7: Muss die befugte Stelle im Sinn des Abs 6 (mit grenzüberschreitenden Handlungen, `stelleImSinnAbs6`) Auskunft über Werkliste, Formate und Tauschpartner geben, und zwar barrierefrei? Für Behinderte und befugte Stellen mit Sitz im Inland, in der EU oder im EWR sowie Rechteinhaber, auf Anfrage.
    * @key 10001848/p42d/abs7/satz1
    * @key 10001848/p42d/abs7/z1
    * @key 10001848/p42d/abs7/z2
    * @key 10001848/p42d/abs7/z3
    * @key 10001848/p42d/abs7/s1 -/
def auskunftBarrierefreiGeschuldet (a : Anfragender) (stelleImSinnAbs6 inlandEuEwr anfrage : Bool) : Wertung :=
  if stelleImSinnAbs6 && anfrage && (a == .rechteinhaber || ((a == .behinderterMensch || a == .befugteStelle) && inlandEuEwr)) then ja else offen

/-- § 42d Abs 9 und § 42h Abs 5 Satz 1: Wirkt eine Klausel, die die freie Nutzung nach § 42d Abs 4 und 5 oder § 42h Abs 1 bis 4 ausschließt? Für die eigene Datenauswertung nach § 42h Abs 6 gilt das nicht.
    * @key 10001848/p42d/abs9
    * @key 10001848/p42h/abs5/satz1 -/
def klauselGegenFreieNutzungWirkt (betrifftFreieNutzung : Bool) : Wertung := if betrifftFreieNutzung then nein else offen

/-- § 42d Abs 8: Schuldet eine befugte Stelle mit Sitz im Inland einen finanziellen Ausgleich? Für Kopieren, Verbreiten, Senden, Zurverfügungstellen und Aufführen. Nur Verwertungsgesellschaften können ihn verlangen.
    * @key 10001848/p42d/abs8/satz1
    * @key 10001848/p42d/abs8/satz3 -/
def ausgleichGeschuldet (greift : Wertung) (sitzImInland : Bool) : Wertung := if sitzImInland then verguetungGeschuldet greift else offen

/-- **Barrierefreie Kopie:** Eine blinde Person darf sich ein gekauftes Buch vorlesen lassen und als Audiodatei speichern. Eine befugte Stelle darf das weitergeben, außerhalb von EU und EWR nur für andere Behinderungen oder Werke. -/
theorem barrierefrei_beispiele :
    sehOderLesebehindert ja nein nein = ja ∧ sehOderLesebehindert nein ja nein = ja ∧ sehOderLesebehindert nein nein ja = ja ∧ sehOderLesebehindert nein nein nein = nein ∧
    befugteStelle ja nein = ja ∧ befugteStelle nein ja = ja ∧ befugteStelle nein nein = nein ∧
    barrierefreieKopie ja ja false = ja ∧ barrierefreieKopie ja nein false = nein ∧ barrierefreieKopie ja nein true = ja ∧ barrierefreieKopie nein ja false = nein ∧
    eigeneBarrierefreieKopieGreift ja ja ja ja ja = ja ∧ eigeneBarrierefreieKopieGreift ja ja ja nein ja = nein ∧ eigeneBarrierefreieKopieGreift ja ja ja ja nein = nein ∧ eigeneBarrierefreieKopieGreift nein ja ja ja ja = nein ∧
    befugteStelleGreift .herstellen ja ja ja nein ja nein false = ja ∧ befugteStelleGreift .herstellen ja ja nein ja ja ja false = nein ∧ befugteStelleGreift .weitergeben ja ja nein ja ja ja false = ja ∧
    befugteStelleGreift .weitergeben ja ja ja nein ja ja false = nein ∧ befugteStelleGreift .weitergeben ja ja ja ja ja nein false = nein ∧ befugteStelleGreift .weitergeben ja ja ja ja ja nein true = ja ∧
    befugteStelleGreift .weitergeben ja ja ja ja nein ja false = nein ∧ befugteStelleGreift .weitergeben ja ja ja ja nein ja true = nein ∧ befugteStelleGreift .weitergeben ja ja ja ja offen ja false = offen ∧
    verfahrenEingerichtet ja ja ja ja = ja ∧ verfahrenEingerichtet ja ja ja nein = nein ∧
    auskunftBarrierefreiGeschuldet .behinderterMensch true true true = ja ∧ auskunftBarrierefreiGeschuldet .befugteStelle true true true = ja ∧ auskunftBarrierefreiGeschuldet .befugteStelle true false true = offen ∧
    auskunftBarrierefreiGeschuldet .rechteinhaber true false true = ja ∧ auskunftBarrierefreiGeschuldet .andere true true true = offen ∧ auskunftBarrierefreiGeschuldet .rechteinhaber true true false = offen ∧ auskunftBarrierefreiGeschuldet .rechteinhaber false true true = offen ∧
    klauselGegenFreieNutzungWirkt true = nein ∧ klauselGegenFreieNutzungWirkt false = offen ∧
    ausgleichGeschuldet ja true = ja ∧ ausgleichGeschuldet ja false = offen ∧ ausgleichGeschuldet nein true = offen ∧ nurUeberVerwertungsgesellschaft ja false = nein := by decide

/-- **Jede Voraussetzung zählt:** Ohne Befugnis keine befugte Stelle, ohne Verfahren keine erfüllten Pflichten. -/
theorem jede_voraussetzung_zaehlt_barrierefrei :
    befugteStelleGreift .herstellen nein ja ja ja ja ja false = nein ∧ befugteStelleGreift .herstellen ja nein ja ja ja ja false = nein ∧
    befugteStelleGreift .weitergeben nein ja ja ja ja ja false = nein ∧ befugteStelleGreift .weitergeben ja nein ja ja ja ja false = nein ∧
    verfahrenEingerichtet nein ja ja ja = nein ∧ verfahrenEingerichtet ja nein ja ja = nein ∧ verfahrenEingerichtet ja ja nein ja = nein := by decide

/-! ## Text und Data Mining (§ 42h) -/

/-- § 42h Abs 3: Ist es eine Forschungseinrichtung? Vorrangiges Ziel Forschung oder forschungsgeleitete Lehre (Z 1), nicht gewinnorientiert, Gewinne reinvestiert oder gewinnorientiert im staatlich anerkannten Auftrag im öffentlichen Interesse (Z 2), kein beherrschendes Unternehmen mit bevorzugtem Zugang (Z 3).
    * @key 10001848/p42h/abs3/satz1
    * @key 10001848/p42h/abs3/z1
    * @key 10001848/p42h/abs3/z2
    * @key 10001848/p42h/abs3/z3 -/
def forschungseinrichtung (forschungVorrang nichtGewinnorientiert reinvestiertGewinne oeffentlicherAuftrag bevorzugterZugangEinesUnternehmens : Wertung) : Wertung :=
  allesErfuellt [forschungVorrang, oder nichtGewinnorientiert (oder reinvestiertGewinne oeffentlicherAuftrag), bevorzugterZugangEinesUnternehmens.nicht]

/-- Für wen zu Forschungszwecken kopiert wird. -/
inductive Auftraggeber where
  /-- Für eine Forschungseinrichtung oder eine Einrichtung des Kulturerbes (Abs 1 Satz 1, auch in einer öffentlich-privaten Partnerschaft). -/
  | einrichtung
  /-- Ein einzelner Forscher (Abs 1 Satz 2), nur für nicht kommerzielle Zwecke. -/
  | einzelforscher
  deriving DecidableEq, Repr

/-- § 42h Abs 1 und 4: Darf zur wissenschaftlichen oder künstlerischen Forschung kopiert werden? `ziel`: für die Einrichtung genügt, dass sie Forschungseinrichtung oder Kulturerbe ist. Die öffentlich-private Partnerschaft schadet nicht.
    * @key 10001848/p42h/abs1/satz1
    * @key 10001848/p42h/abs1/satz2
    * @key 10001848/p42h/abs4 -/
def forschungsMiningGreift (tag : Datum) (wer : Auftraggeber) (einrichtungsErfordernis rechtmaessigerZugang zurForschungAutomatisiert nichtKommerziellGerechtfertigt : Wertung) : Wertung :=
  if tag.lt ⟨2022, 1, 1⟩ then offen else
  allesErfuellt [rechtmaessigerZugang, zurForschungAutomatisiert, match wer with
    | .einrichtung => einrichtungsErfordernis
    | .einzelforscher => nichtKommerziellGerechtfertigt]

/-- § 42h Abs 2 Satz 1: Darf die Forschungskopie noch gespeichert bleiben? Unter angemessenen Sicherheitsvorkehrungen, solange der Forschungszweck (auch die Überprüfung) es rechtfertigt.
    * @key 10001848/p42h/abs2/satz1 -/
def speichernBleibtZulaessig (angemesseneSicherheit forschungszweckRechtfertigt : Wertung) : Wertung := und angemesseneSicherheit forschungszweckRechtfertigt

/-- § 42h Abs 2 Satz 3: Darf die Kopie anderen zugänglich gemacht werden? Einem bestimmt abgegrenzten Kreis für gemeinsame Forschung oder einzelnen Dritten zur Qualitätsprüfung, soweit nicht kommerziell.
    * @key 10001848/p42h/abs2/satz3 -/
def zugaenglichmachenFuerForschungGreift (abgegrenzterForschungskreis einzelnerPruefer nichtKommerziellGerechtfertigt : Wertung) : Wertung :=
  und (oder abgegrenzterForschungskreis einzelnerPruefer) nichtKommerziellGerechtfertigt

/-- § 42h Abs 6 Satz 1 und 2: Darf jemand für den eigenen Gebrauch zur Datenauswertung kopieren? Rechtmäßiger Zugang nötig. Ein ausdrückliches Verbot, das angemessen kenntlich gemacht ist, sperrt.
    * @key 10001848/p42h/abs6/satz1
    * @key 10001848/p42h/abs6/satz2 -/
def eigenesMiningGreift (tag : Datum) (eigenerGebrauch rechtmaessigerZugang ausdruecklichVerboten angemessenKenntlich : Wertung) : Wertung :=
  if tag.lt ⟨2022, 1, 1⟩ then offen else
  allesErfuellt [eigenerGebrauch, rechtmaessigerZugang, (und ausdruecklichVerboten angemessenKenntlich).nicht]

/-- § 42h Abs 6 Satz 3: Darf die Kopie für die Auswertung noch behalten werden? Solange das für Auswertung und Informationsgewinnung notwendig ist.
    * @key 10001848/p42h/abs6/satz3 -/
def eigeneKopieBehaltenGreift (nochNotwendigFuerAuswertung : Wertung) (kopieNachSatz1 : Wertung) : Wertung := und kopieNachSatz1 nochNotwendigFuerAuswertung

/-- **Data-Mining:** Wer eine öffentlich zugängliche Seite für sich auswertet, darf kopieren, solange der Betreiber kein angemessen kenntlich gemachtes Verbot (etwa maschinenlesbar) angebracht hat. Ein Forschungsinstitut darf trotz Verbot kopieren. -/
theorem tdm_beispiele :
    eigenesMiningGreift ⟨2026, 3, 2⟩ ja ja nein nein = ja ∧ eigenesMiningGreift ⟨2026, 3, 2⟩ ja ja ja ja = nein ∧ eigenesMiningGreift ⟨2026, 3, 2⟩ ja ja ja nein = ja ∧ eigenesMiningGreift ⟨2026, 3, 2⟩ ja ja offen ja = offen ∧
    eigenesMiningGreift ⟨2026, 3, 2⟩ ja nein nein nein = nein ∧ eigenesMiningGreift ⟨2026, 3, 2⟩ nein ja nein nein = nein ∧ eigenesMiningGreift ⟨2022, 1, 1⟩ ja ja nein nein = ja ∧ eigenesMiningGreift ⟨2021, 12, 31⟩ ja ja nein nein = offen ∧
    forschungsMiningGreift ⟨2026, 3, 2⟩ .einrichtung ja ja ja nein = ja ∧ forschungsMiningGreift ⟨2026, 3, 2⟩ .einrichtung nein ja ja ja = nein ∧ forschungsMiningGreift ⟨2026, 3, 2⟩ .einzelforscher nein ja ja ja = ja ∧
    forschungsMiningGreift ⟨2026, 3, 2⟩ .einzelforscher ja ja ja nein = nein ∧ forschungsMiningGreift ⟨2026, 3, 2⟩ .einrichtung ja nein ja ja = nein ∧ forschungsMiningGreift ⟨2026, 3, 2⟩ .einrichtung ja ja nein ja = nein ∧
    forschungsMiningGreift ⟨2022, 1, 1⟩ .einrichtung ja ja ja nein = ja ∧ forschungsMiningGreift ⟨2021, 12, 31⟩ .einrichtung ja ja ja nein = offen ∧
    forschungseinrichtung ja ja nein nein nein = ja ∧ forschungseinrichtung ja nein ja nein nein = ja ∧ forschungseinrichtung ja nein nein ja nein = ja ∧ forschungseinrichtung ja nein nein nein nein = nein ∧
    forschungseinrichtung nein ja ja ja nein = nein ∧ forschungseinrichtung ja ja ja ja ja = nein ∧
    speichernBleibtZulaessig ja ja = ja ∧ speichernBleibtZulaessig nein ja = nein ∧ speichernBleibtZulaessig ja nein = nein ∧
    zugaenglichmachenFuerForschungGreift ja nein ja = ja ∧ zugaenglichmachenFuerForschungGreift nein ja ja = ja ∧ zugaenglichmachenFuerForschungGreift ja ja nein = nein ∧ zugaenglichmachenFuerForschungGreift nein nein ja = nein ∧
    eigeneKopieBehaltenGreift ja ja = ja ∧ eigeneKopieBehaltenGreift nein ja = nein ∧ eigeneKopieBehaltenGreift ja nein = nein := by decide

end AustrianLawLean.UrhG.BarrierefreiUndDataMining
