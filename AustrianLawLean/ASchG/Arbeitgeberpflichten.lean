import AustrianLawLean.Grundlagen.Wertung

/-!
# Was der Arbeitgeber für die Sicherheit tun muss (§§ 3, 6, 7, 17, 18 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 3 (`NOR40144390`), § 6 (`NOR40144392`), § 7 (`NOR40144393`), § 17 (`NOR12108914`), § 18 (`NOR40144396`).

* **Kosten:** Sicherheit zahlt der Arbeitgeber, nie die Beschäftigten.
* **Gefahr:** Bei ernster, unmittelbarer und nicht vermeidbarer Gefahr muss man aufhören und weggehen können. Weitergearbeitet wird erst, wenn die Gefahr vorbei ist, außer in begründeten Ausnahmefällen.
* **Eignung:** Wer durch eine Arbeit wegen seiner Gesundheit besonders gefährdet wäre, darf sie nicht machen, sobald der Arbeitgeber davon weiß.
* **Reihenfolge:** Zuerst die Gefahr vermeiden, dann alle gemeinsam schützen, erst zuletzt jeden Einzelnen mit Helm oder Gurt.
* **Aufsicht:** Ist der Arbeitgeber nicht genug vor Ort, muss er eine geeignete Person beauftragen.
* **Seit wann:** §§ 3, 6 und 7 gelten in dieser Fassung seit 1. Jänner 2013. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §3`, `§6`, `§7`, `§17` und `§18`.

* **VwGH 2005/02/0222, 27. 1. 2006** (`ECLI:AT:VWGH:2006:2005020222.X01`): Bestraft wird der Arbeitgeber, weil er »nicht dafür sorgt«, dass die Beschäftigten bei Gefahr richtig handeln können. Man muss ihm also ein Unterlassen vorwerfen.
* **VwGH Ra 2016/02/0236, 7. 4. 2017** (`ECLI:AT:VWGH:2017:RA2016020236.L01`): Auch ein krasser Fehler eines Arbeitnehmers entlastet den Arbeitgeber nicht, wenn ein wirksames Kontrollsystem gefehlt hat.
* **OGH 9 ObA 143/07f, 5. 6. 2008** (RS0123840): Der Arbeitgeber verletzt seine Fürsorgepflicht, wenn er für den Rücktransport von einer Arbeitsstätte gar nicht vorsorgt, obwohl das nach den Umständen besonders wichtig wäre.
* **OGH 1 Ob 2192/96a, 28. 1. 1997** (RS0029548): Bloße Anweisungen ersetzen technische Schutzeinrichtungen grundsätzlich nicht. Der Rechtssatz stammt aus der Zeit vor dem heutigen Gesetz.

## Zweifel

* **Ohne ernste und unmittelbare Gefahr:** § 3 Abs 3 Z 3 regelt nur, wann nicht wieder gearbeitet werden soll. Ist die Gefahr vorbei, sagt er nichts; andere Gründe können dagegen sprechen. Ergebnis `offen`.
* **Begründete Ausnahmefälle:** Wann trotz ernster Gefahr weitergearbeitet werden darf, sagt § 3 Abs 3 Z 3 nicht. Ergebnis `offen`.
* **Weggehen ohne Anweisung:** § 3 verpflichtet den Arbeitgeber. Welche Folgen das Weggehen im Arbeitsvertrag hat, steht nicht im ASchG und ist hier nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10008910/p3/abs1/satz1: allgemeine Pflicht, für Sicherheit zu sorgen.
* @nicht-modelliert 10008910/p3/abs1/satz3: allgemeine Pflicht zu den nötigen Maßnahmen.
* @nicht-modelliert 10008910/p3/abs2: Pflicht, sich über den Stand der Technik zu informieren.
* @nicht-modelliert 10008910/p3/abs4: Anweisungen für den Fall, dass kein Vorgesetzter erreichbar ist.
* @nicht-modelliert 10008910/p3/abs5: Arbeitgeber, die selbst mitarbeiten, dürfen niemanden gefährden.
* @nicht-modelliert 10008910/p6/abs1: Eignung beim Übertragen von Aufgaben berücksichtigen.
* @nicht-modelliert 10008910/p6/abs5/satz1: Rücksicht auf behinderte Arbeitnehmer.
* @nicht-modelliert 10008910/p7/z2: Risiken abschätzen, die sich nicht vermeiden lassen. Zur Beurteilung der Gefahren siehe `ASchG.Gefahrenermittlung`.
* @nicht-modelliert 10008910/p7/z4: Faktor Mensch.
* @nicht-modelliert 10008910/p7/z4a: Gestaltung der Aufgaben und Abläufe.
* @nicht-modelliert 10008910/p7/z5: Stand der Technik.
* @nicht-modelliert 10008910/p7/z6: Gefahrenmomente verringern.
* @nicht-modelliert 10008910/p7/z7: Planung der Gefahrenverhütung.
* @nicht-modelliert 10008910/p7/z9: Anweisungen an die Arbeitnehmer.
* @nicht-modelliert 10008910/p17/abs1: Instandhalten und Reinigen.
* @nicht-modelliert 10008910/p18: Auftrag an den Minister, Verordnungen zu erlassen.
* Besondere Verbote für Schwangere und Jugendliche: `MSchG` und `KJBG`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 6, 7, 17, 18 ASchG: Kosten der Sicherheit, Weggehen bei Gefahr, Eignung, Reihenfolge der Schutzmaßnahmen | `sicherheit_zahlt_arbeitgeber`, `bei_gefahr_weggehen`, `helm_erst_zuletzt`

namespace AustrianLawLean.ASchG.Arbeitgeberpflichten

open Grundlagen.Wertung (Wertung)

/-- § 3 Abs 1 Satz 2: Dürfen Beschäftigte für eine Maßnahme so viel zahlen? `schutzmassnahme`: Sie dient Sicherheit und Gesundheitsschutz bei der Arbeit. Sonst sagt das ASchG dazu nichts.
    * @key 10008910/p3/abs1/satz2 -/
def beitragErlaubt (schutzmassnahme : Bool) (cent : Nat) : Wertung := if !schutzmassnahme then .offen else Wertung.ofBool (cent == 0)

/-- Eine Gefahr am Arbeitsplatz. -/
structure Gefahr where
  ernst : Bool
  unmittelbar : Bool
  vermeidbar : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 3 Z 1 und 2: Muss der Arbeitgeber ermöglichen, dass man sofort aufhört und weggeht?
    * @key 10008910/p3/abs3/satz1
    * @key 10008910/p3/abs3/z1
    * @key 10008910/p3/abs3/z2 -/
def weggehenErmoeglichen (g : Gefahr) : Bool := g.ernst && g.unmittelbar && !g.vermeidbar

/-- § 3 Abs 3 Z 3: Darf man nach dem Weggehen auffordern, wieder zu arbeiten? Besteht keine ernste und unmittelbare Gefahr mehr, steht dieses Verbot nicht im Weg, sagt aber auch sonst nichts (`offen`). `gefahrBesteht`: Eine ernste und unmittelbare Gefahr besteht noch. `ausnahmeBehauptet`: Jemand beruft sich auf einen begründeten Ausnahmefall.
    * @key 10008910/p3/abs3/z3 -/
def weiterarbeiten (gefahrBesteht ausnahmeBehauptet : Bool) : Wertung := if gefahrBesteht && !ausnahmeBehauptet then .nein else .offen

/-- § 3 Abs 6: Ist für die Aufsicht vor Ort gesorgt? `genugAnwesend`: Der Arbeitgeber ist selbst im nötigen Umfang dort. `beauftragt`: Er hat jemanden beauftragt. `geeignet`: Diese Person ist geeignet.
    * @key 10008910/p3/abs6 -/
def aufsichtOk (genugAnwesend : Wertung) (beauftragt : Bool) (geeignet : Wertung) : Wertung := Wertung.oder genugAnwesend (Wertung.und (Wertung.ofBool beauftragt) geeignet)

/-- § 3 Abs 7: Braucht es Sicherheitszeichen? Nur wenn andere technische und organisatorische Maßnahmen die Gefahr nicht vermeiden oder genug begrenzen.
    * @key 10008910/p3/abs7 -/
def kennzeichnungNoetig (gefahr andereMassnahmenReichen : Wertung) : Wertung := Wertung.und gefahr andereMassnahmenReichen.nicht

/-- § 6 Abs 2: Darf jemand in einen Bereich mit erheblichen oder spezifischen Gefahren?
    * @key 10008910/p6/abs2 -/
def zugangErlaubt (gefahrenbereich ausreichendAngewiesen : Bool) : Bool := !gefahrenbereich || ausreichendAngewiesen

/-- § 6 Abs 3: Verbietet Abs 3, jemanden mit dieser Arbeit zu beschäftigen? `besondereGefahr`: Wegen seiner Gesundheit wäre er dabei besonders gefährdet oder könnte andere gefährden, etwa bei Anfallsleiden oder schlechtem Sehen. `bekannt`: Der Arbeitgeber weiß es.
    * @key 10008910/p6/abs3/satz1
    * @key 10008910/p6/abs3/satz2 -/
def wegenGesundheitVerboten (besondereGefahr : Wertung) (bekannt : Bool) : Wertung := Wertung.und (Wertung.ofBool bekannt) besondereGefahr

/-- § 6 Abs 4: Verbietet dieser Absatz, eine Frau mit der Arbeit zu beschäftigen? `spezifischeGefahr`: Die Arbeit kann für Frauen eine spezifische Gefahr bewirken. Andere Verbote, etwa der Mutterschutz, sind hier nicht geprüft. `bedingungenVermeidenGefahr`: Bedingungen oder Einschränkungen vermeiden diese Gefahr.
    * @key 10008910/p6/abs4 -/
def fuerFrauenVerboten (spezifischeGefahr bedingungenVermeidenGefahr : Wertung) : Wertung := Wertung.und spezifischeGefahr bedingungenVermeidenGefahr.nicht

/-- Was das Arbeitsinspektorat bei einer Gefahr für behinderte Arbeitnehmer tut. -/
inductive Bescheid where
  | keiner
  /-- Untersagen oder von Bedingungen abhängig machen. -/
  | untersagenOderBedingungen
  deriving DecidableEq, Repr

/-- § 6 Abs 5 Satz 2: Das Arbeitsinspektorat hat zu handeln, wenn eine Arbeit für behinderte Arbeitnehmer wegen ihres Zustands gefährlich sein kann.
    * @key 10008910/p6/abs5/satz2 -/
def bescheidBeiBehinderung (gefahrMoeglich : Bool) : Bescheid := if gefahrMoeglich then .untersagenOderBedingungen else .keiner

/-- Schutzmaßnahmen in der Reihenfolge des § 7. -/
inductive Massnahme where
  /-- Z 1: Die Gefahr ganz vermeiden. -/
  | vermeiden
  /-- Z 3: An der Quelle bekämpfen, etwa eine leisere Maschine. -/
  | anDerQuelle
  /-- Z 8: Schutz für alle, etwa ein Geländer. -/
  | kollektiv
  /-- Z 8: Schutz für Einzelne, etwa Helm oder Gehörschutz. -/
  | individuell
  deriving DecidableEq, Repr

/-- § 7 Z 1, 3 und 8: Welche Maßnahme zuerst kommt. `moeglich`: Welche davon in Betracht kommen. Den Vorrang vor dem Schutz Einzelner nennt Z 8 ausdrücklich; die übrige Reihenfolge folgt der Aufzählung.
    * @key 10008910/p7/t1/satz1
    * @key 10008910/p7/z1
    * @key 10008910/p7/z3
    * @key 10008910/p7/z8 -/
def zuerst (moeglich : Massnahme → Bool) : Option Massnahme := [Massnahme.vermeiden, .anDerQuelle, .kollektiv, .individuell].find? moeglich

/-- § 17 Abs 2: Darf ein festgestellter Mangel an Anlagen, Arbeitsmitteln, Schutzausrüstung oder Brandschutz liegen bleiben? `unverzueglichBehoben`: Er wurde ohne unnötigen Aufschub behoben. `regelmaessigGeprueft`: Es wird in regelmäßigen Abständen geprüft.
    * @key 10008910/p17/abs2 -/
def pruefpflichtErfuellt (regelmaessigGeprueft mangel unverzueglichBehoben : Bool) : Bool := regelmaessigGeprueft && (!mangel || unverzueglichBehoben)

/-- **Kosten:** Für Schutzmaßnahmen dürfen Beschäftigte keinen Cent zahlen. -/
theorem sicherheit_zahlt_arbeitgeber : beitragErlaubt true 0 = .ja ∧ beitragErlaubt true 1 = .nein ∧ beitragErlaubt false 1 = .offen := by decide

/-- **Gefahr:** Ist die Gefahr ernst, unmittelbar und nicht vermeidbar, muss man weggehen können. Fehlt eines davon, gilt diese Regel nicht. Solange die ernste Gefahr besteht, darf niemand zurückgeschickt werden. -/
theorem bei_gefahr_weggehen :
    weggehenErmoeglichen ⟨true, true, false⟩ = true ∧ weggehenErmoeglichen ⟨false, true, false⟩ = false ∧ weggehenErmoeglichen ⟨true, false, false⟩ = false ∧ weggehenErmoeglichen ⟨true, true, true⟩ = false ∧
    weiterarbeiten true false = .nein ∧ weiterarbeiten true true = .offen ∧ weiterarbeiten false false = .offen := by decide

/-- **Aufsicht und Zeichen:** Ist der Arbeitgeber nicht genug vor Ort, braucht es eine beauftragte Person. Schilder braucht es, wenn anderes nicht reicht. -/
theorem aufsicht_und_zeichen :
    aufsichtOk .nein false .ja = .nein ∧ aufsichtOk .nein true .ja = .ja ∧ aufsichtOk .nein true .nein = .nein ∧ aufsichtOk .ja false .nein = .ja ∧ kennzeichnungNoetig .ja .nein = .ja ∧ kennzeichnungNoetig .ja .ja = .nein ∧ kennzeichnungNoetig .nein .nein = .nein := by decide

/-- **Gesundheit:** Weiß der Arbeitgeber von einem Anfallsleiden, das bei der Arbeit gefährlich wäre, darf er diese Arbeit nicht zuteilen. Weiß er nichts davon, greift dieses Verbot nicht. -/
theorem anfallsleiden_und_arbeit :
    wegenGesundheitVerboten .ja true = .ja ∧ wegenGesundheitVerboten .ja false = .nein ∧ wegenGesundheitVerboten .nein true = .nein ∧ wegenGesundheitVerboten .offen true = .offen ∧
    zugangErlaubt true false = false ∧ zugangErlaubt true true = true ∧ zugangErlaubt false false = true := by decide

/-- **Frauen und Menschen mit Behinderung:** Frauen dürfen eine für sie besonders gefährliche Arbeit nur machen, wenn Bedingungen die Gefahr vermeiden. Für behinderte Arbeitnehmer greift das Arbeitsinspektorat mit Bescheid ein. -/
theorem besondere_gefahr_fuer_gruppen :
    fuerFrauenVerboten .ja .nein = .ja ∧ fuerFrauenVerboten .ja .ja = .nein ∧ fuerFrauenVerboten .nein .nein = .nein ∧ fuerFrauenVerboten .ja .offen = .offen ∧
    bescheidBeiBehinderung true = .untersagenOderBedingungen ∧ bescheidBeiBehinderung false = .keiner := by decide

/-- **Helm zuletzt:** Solange ein Geländer möglich ist, genügt der Gurt für den Einzelnen nicht. -/
theorem helm_erst_zuletzt :
    zuerst (fun m => m == .kollektiv || m == .individuell) = some .kollektiv ∧ zuerst (fun m => m == .individuell) = some .individuell ∧
    zuerst (fun _ => true) = some .vermeiden ∧ zuerst (fun m => m != .vermeiden) = some .anDerQuelle ∧ zuerst (fun _ => false) = none := by decide

/-- **Prüfen:** Regelmäßig prüfen genügt nicht, wenn ein gefundener Mangel liegen bleibt. -/
theorem mangel_sofort_beheben : pruefpflichtErfuellt true true false = false ∧ pruefpflichtErfuellt true true true = true ∧ pruefpflichtErfuellt true false false = true ∧ pruefpflichtErfuellt false false false = false := by decide

end AustrianLawLean.ASchG.Arbeitgeberpflichten
