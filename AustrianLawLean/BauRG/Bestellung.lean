import AustrianLawLean.BauRG.Regime
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.WGG.UebergangBestand

/-!
# Baurechtsgesetz: Bestellung des Baurechts (Dauer, Bauzins, Bestandsgarantie, Antragsunterlagen)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, BauRG (RGBl. Nr. 86/1912, Gesetzesnummer `10001732`): § 1 (`NOR12035382`), § 3 (`NOR12035380`), § 4 (`NOR12035383`), § 5 (`NOR12035384`), § 13 (`NOR40138422`).
Die §§ 1, 3, 4 und 5 gelten in dieser Form seit 1. Juli 1990, § 13 seit 1. Mai 2012. Für Bestellungen vor dem 1. Juli 1990 gilt die
alte Fassung (`BauRG/Regime.lean`): Dauer 30 bis 80 Jahre, kein Wertsicherungsbauzins bei der Bestellung, § 2 zum Eigentümer. §§ 1, 4
und 5 hatten denselben Wortlaut (im RIS gelesen: `NOR12023172`, `NOR12023175`, `NOR12023176`). Ein vor dem 1. Juli 1990 vereinbarter
Index, der der neuen Fassung entspricht, ist seit diesem Tag nach Art. III Abs 2 wirksam (`BauRG/Uebergang1990.lean`); die Prüfung
hier beurteilt nur die Bestellung.

**Annahmen zu § 13 Satz 2:** ‚Zeitpunkt der Antragstellung‘ ist das Einlangen des Ansuchens beim Grundbuchsgericht (*Lesart* nach
§ 93 GBG 1955 und § 29 Abs 1 GBG 1955: Der Zeitpunkt des Einlangens ist für die Beurteilung des Ansuchens und für den Rang
entscheidend); ein Postlauf zählt nicht.

**§ 903 ABGB** (NOR12018627), zum Endtag: „Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines Versäumnisses
treten erst mit dem Ablauf des letzten Tages der Frist ein.“ Das Erlöschen eines Rechts durch Zeitablauf ist weder das eine noch das
andere, und § 902 Abs 2 ABGB sagt nur, auf welchen Tag das Ende einer Frist fällt. Ob das Baurecht mit Beginn oder mit Ablauf des
vereinbarten Endtags erlischt, ist im Gesetz nicht geregelt; eine Entscheidung dazu fand sich nicht (Volltextsuche in den
Rechtssätzen, Justiz, 22. 12. 2026). Am Endtag selbst antwortet das Modell daher überall `offen` (`erloschenDurchZeit`).

**§ 1 BauRG** (NOR12035382), Abs 1 und 3: „(1) Ein Grundstück kann mit dem dinglichen, veräußerlichen und vererblichen
Rechte, auf oder unter der Bodenfläche ein Bauwerk zu haben, belastet werden (Baurecht).“ „(3) Die Beschränkung des
Baurechtes auf einen Teil eines Gebäudes, insbesondere ein Stockwerk, ist unzulässig.“

**§ 3 BauRG** (NOR12035380): „(1) Das Baurecht kann nicht auf weniger als zehn und nicht mehr als hundert Jahre bestellt
werden. (2) Besteht das Entgelt für die Bestellung des Baurechtes in wiederkehrenden Leistungen (Bauzins), so muß deren
Ausmaß und Fälligkeit bestimmt sein; Wertsicherungsvereinbarungen sind zulässig, sofern das Ausmaß des Bauzinses nicht
durch die Bezugnahme auf den Wert von Grund und Boden bestimmt wird.“

**§ 4 BauRG** (NOR12035383): „(1) Das Baurecht kann nicht durch eine auflösende Bedingung beschränkt werden. (2) Das
Erlöschen des Baurechtes wegen Verzuges in der Berichtigung des Bauzinses kann nur für den Fall vereinbart werden, daß der
Bauzins für wenigstens zwei aufeindanderfolgende Jahre rückständig bleibt.“

**§ 5 BauRG** (NOR12035384), Abs 2 Satz 1: „Ein Baurecht kann nicht an einem Teile eines Grundbuchskörpers begründet
werden.“

**§ 13 BauRG** (NOR40138422): „Dem Ansuchen um Eintragung des Baurechtes sind Bescheinigungen der zur Vorschreibung und
Eintreibung der von der Liegenschaft zu entrichtenden Steuern und sonstigen öffentlichen Abgaben berufenen Stellen darüber
anzuschließen, dass keine Ansprüche bestehen, die ein Vorzugsrecht vor den im Grundbuch eingetragenen Pfandrechten
genießen. Diese Bescheinigungen dürfen im Zeitpunkt der Antragstellung nicht älter als drei Monate sein.“

## Rechtsprechung

Abfragen im RIS (Justiz) am 13. 12. 2026: „BauRG“ (39 Treffer), „BauRG §4“ (9), „BauRG §3“ (7), „BauRG §9“ (1). Gelesen sind die
Rechtssätze zu §§ 1 Abs 3, 3, 4 und 5 Abs 2 (alle 39 Treffer der Abfrage „BauRG“ nach ihrer Normenliste durchgesehen, Review):

* **RS0052489** (OGH, 5 Ob 50/93; ECLI:AT:OGH0002:1993:RS0052489): »Das Erlöschen des Baurechts kann kraft ausdrücklicher
  gesetzlicher Anordnung in § 4 Abs 2 BauRG überhaupt nur für den Fall vereinbart werden, daß der Bauzins für wenigstens zwei
  aufeinanderfolgende Jahre rückständig bleibt. Daher ist dies auch der einzige Grund, der für die Vereinbarung einer
  (außerordentlichen) Kündigungsmöglichkeit im Baurechtsvertrag in Frage kommt.« Das geht über den Wortlaut hinaus
  (Kündigungsmöglichkeit): Es trägt `Bestellung.weitererBeendigungsgrund`.
* **RS0118459** (OGH, 5 Ob 152/03v; ECLI:AT:OGH0002:2003:RS0118459): »Eine im Baurechtsvertrag vereinbarte auflösende
  Bedingung, eine dieser gleichzuhaltende Vereinbarung eines unbestimmten Endtermins, vereinbarte Kündigungsmöglichkeiten
  oder vertragliche Veräußerungsbeschränkungen, die ein Zuwiderhandeln gegen das Veräußerungsverbot mit dem Erlöschen des
  Baurechts sanktionieren, laufen der zwingenden Bestimmung des § 4 BauRG zuwider.«
* **RS0118460** (OGH, 5 Ob 152/03v; ECLI:AT:OGH0002:2003:RS0118460): »Jede in einem Baurechtsvertrag vereinbarte, über den
  Tatbestand des § 4 Abs 2 BauRG hinausgehende Kündigungsmöglichkeit ist zunächst einmal als unzulässig zu betrachten und
  verhindert damit die Verbücherung des Baurechts. Damit ist aber nicht gesagt, dass nicht wichtige Auflösungsgründe die
  Bestandsgarantie des § 4 BauRG beseitigen können. Ob vereinbarte Kündigungsgründe das Gewicht des in § 4 Abs 2 BauRG
  normierten Erlöschungsgrundes erreichen, kann jedoch nur vom Streitrichter beurteilt werden.« Deshalb ist das Gewicht
  eines weiteren Grundes eine `Wertung`, nie ein `Bool`.
* **RS0052476** (OGH, 3 Ob 167/37; ECLI:AT:OGH0002:1937:RS0052476): »Die Vertragsbestimmung, kraft welcher sich der
  Bauberechtigte bei Eintritt bestimmter Umstände (Nichtvollendung des Bauwerkes) die Rückübertragung an sich vorbehält,
  ist keine nach § 4 unzulässige auflösende Bedingung.« Eine Grenze der Wertung `aufloesendeBedingung`: Nicht jede
  Klausel mit Bedingungscharakter ist eine auflösende Bedingung im Sinn des § 4 Abs 1.
* **RS0052450** (OGH, 5 Ob 6/94; ECLI:AT:OGH0002:1994:RS0052450): »Mit dem in § 14 Abs 1 Z 4 WGG erwähnten Entgeltbestandteil
  "Bauzins" ist der gesetzlich zulässige Bauzins gemeint; eine Vereinbarung, die sich zum Nachteil der Nutzungsberechtigten
  über § 3 Abs 2 BauRG hinwegsetzt, ist gemäß § 21 Abs 1 Z 1 WGG rechtsunwirksam […]« (nur als Quelle: das Modell
  prüft das WGG nicht).
* **RS0103290** (OGH, 5 Ob 135/95; ECLI:AT:OGH0002:1996:RS0103290) lässt eine Verlängerung während des Bestehens zu,
  solange die gesetzliche Höchstdauer nicht überschritten wird; das Modell rechnet sie nicht (Nicht modelliert).

* **RS0118461** (OGH, 5 Ob 152/03v; ECLI:AT:OGH0002:2003:RS0118461): »Auch die Zulässigkeit vorzeitiger Kündigungsvereinbarungen
  oder Auflösungsvereinbarungen zugunsten des Baurechtsnehmers sind mit dem Baurecht nur so weit vereinbar, als die
  vereinbarten Gründe an Gewicht den in § 4 Abs 2 BauRG normierten Erlöschungsgrund erreichen.« Dieselbe Gewichtsschranke
  gilt danach auch für Vereinbarungen zugunsten des Baurechtsnehmers; `weitererBeendigungsgrund` meint beide.
* **RS0134681** (OGH, 3 Ob 220/23h, 31. 1. 2024; ECLI:AT:OGH0002:2024:RS0134681), zu § 1 Abs 3: »Gemäß § 1 Abs 3 BauRG muss
  Gegenstand eines zulässigen Baurechts ein selbständiges Gebäude sein. Die Abgrenzung zwischen selbständigem Gebäude und
  bloßem Gebäudeteil ist von bautechnischen und nicht von wirtschaftlichen Umständen abhängig.« (Rechtssatz gelesen, der
  Entscheidungstext nicht). `nurTeilEinesGebaeudes` ist das Ergebnis dieser
  Abgrenzung als Eingabe (`Wertung`, Issue #963: im Einzelfall kann die Abgrenzung offen sein).
* **RS0052502** (OGH, 5 Ob 50/93, 15. 6. 1993; ECLI:AT:OGH0002:1993:RS0052502): »Die Dauer des Baurechts darf auch nicht durch den
  Vorbehalt einer Kündigungsmöglichkeit im Ungewissen bleiben.« Das Modell nimmt das nur über die Wertung
  `weitererBeendigungsgrund` auf, nicht als eigene Dauerregel.
* **RS0052496** (OGH, 5 Ob 50/93, 15. 6. 1993; ECLI:AT:OGH0002:1993:RS0052496): »Veräußerungsbeschränkungen bilden kein
  Eintragungshindernis für das Baurecht, sofern ein Zuwiderhandeln des Baurechtsinhabers nicht die Rechtsfolge einer Auflösung des
  Vertragsverhältnisses - sei es automatisch oder im Wege der Kündigung - auslöst.« Ebenso **RS0110788** (OGH, 5 Ob 205/98b,
  29. 9. 1998; ECLI:AT:OGH0002:1998:RS0110788): »Zulässig sind im Verhältnis zwischen Baurechtsgeber und Baurechtsnehmer vertragliche
  Veräußerungsbeschränkungen, die die Veräußerlichkeit des Baurechts nicht schlechthin, sondern nur für eine bestimmte Zeit oder in
  bestimmten Fällen aufheben.« Das schränkt RS0118459 ein: Nur eine Veräußerungsbeschränkung, deren Verletzung das Erlöschen
  nach sich zieht, läuft § 4 zuwider.
* **RS0052451** und **RS0052452** (OGH, Bauzins bei gemeinnützigen Bauvereinigungen bzw. bei Anteilsschenkung; ECLI:AT:OGH0002:1994:RS0052451,
  ECLI:AT:OGH0002:1993:RS0052452): Einordnung ohne Folge für diese Prüfung, nicht modelliert.
* **RS0115311** (OGH, 5 Ob 31/01x, 29. 5. 2001; ECLI:AT:OGH0002:2001:RS0115311), zu § 5 Abs 2 Satz 1: »Es entspricht einhelliger
  Auffassung, dass sich das Baurecht als Belastung des Grundstücks nur auf den ganzen Grundbuchskörper beziehen kann. Von dem auf der
  ganzen Liegenschaft haftenden Baurecht ist die zwischen den Parteien vereinbarte Nutzungsbefugnis des Bauberechtigten, die räumlich
  begrenzt auf Teile des Baurechtsgrundstückes eingeschränkt sein kann, zu unterscheiden.« Folge für das Modell:
  `nurTeilEinesGrundbuchskoerpers` ist nur wahr, wenn das Baurecht selbst an einem Teil begründet werden soll; eine räumlich begrenzte
  Nutzungsbefugnis bei einem Baurecht an der ganzen Liegenschaft ist es nicht (Rechtssatz gelesen, der Entscheidungstext nicht).

* **VwGH Ra 2019/16/0163** (9. 10. 2019, zu § 3 Abs 1): »Eine Verlängerung eines bestehenden Baurechtes kommt materiellrechtlich
  einer Neubegründung eines Baurechtes gleich, wobei durch die Verlängerung die gesetzliche Höchstdauer des Baurechts nicht
  überschritten werden darf«. Die Verlängerung ist nicht modelliert (siehe unten).
* **VfGH G 35/2026** (28. 4. 2026) und **G 121/2026** (16. 6. 2026), Anträge gegen § 4 Abs 2 (hilfsweise §§ 3 und 4 und Art. III):
  beide formell zurückgewiesen (fehlende Unterlage bzw. verspätete Einbringung); keine Aussage zur Verfassungsmäßigkeit.
* **VwGH zum BauRG** (Abfrage „BauRG“, 33 Treffer, 22. 12. 2026, durchgesehen): überwiegend Abgaben, Bilanz und Baurecht der
  Länder. Zu § 6 (99/07/0187 und Ro 2019/07/0013) und § 9 (2002/16/0083, Ro 2019/16/0006) siehe `BauRG/Rechtsstellung.lean`; zu
  § 3 Abs 1: 99/16/0405 (99 Jahre entsprechen den Grenzen). Keine Entscheidung ändert ein Ergebnis dieses Moduls.

## Spannungen

### Wortlaut „nur“ in § 4 Abs 2 gegenüber der Gewichtsschranke der Rechtsprechung
**Art:** Höchstgericht

**Wortlaut:** § 4 Abs 2 „kann nur für den Fall vereinbart werden, daß der Bauzins für wenigstens zwei aufeindanderfolgende Jahre rückständig bleibt“ (NOR12035383)

**Rechtsprechung:** RS0052489 (OGH 5 Ob 50/93, 15. 6. 1993): „Daher ist dies auch der einzige Grund, der für die Vereinbarung einer (außerordentlichen) Kündigungsmöglichkeit im Baurechtsvertrag in Frage kommt.“ und „Andere Interessen des Grundeigentümers, etwa die vertragsgemäße Errichtung und Nutzung des Gebäudes, können eine Verwirkungsklausel oder Kündigungsklausel nicht gültig machen.“ Dagegen RS0118460 (OGH 5 Ob 152/03v, 21. 10. 2003, zuletzt 5 Ob 174/25m): „Damit ist aber nicht gesagt, dass nicht wichtige Auflösungsgründe die Bestandsgarantie des § 4 BauRG beseitigen können.“

**Modell:** Das Feld `weitererBeendigungsgrund` folgt RS0118460 und RS0118461 (Gewicht entscheidet der Streitrichter, daher `Wertung`). Satz 1 von RS0118460 („zunächst einmal als unzulässig zu betrachten und verhindert damit die Verbücherung des Baurechts“) betrifft das Grundbuchsverfahren; das Modell bildet nicht die Eintragung ab, sondern die Gewichtsschranke der Sätze 2 und 3 (*Lesart*; eine Aufspaltung in Tatsache „Kündigung vereinbart“ und Wertung „Gewicht“ ist nicht gemacht).

## Befunde

* **Dauer, beide Grenzen (`dauer_grenzen`):** Ein Baurecht ab 1. 3. 2027 mit Ende am 1. 3. 2037 (zehn Jahre) ist zulässig, mit Ende
  einen Tag früher (28. 2. 2037) offen, weil es dann vom Erlöschen mit Beginn oder Ablauf dieses Tages abhängt; mit Ende am
  1. 3. 2127 (hundert Jahre) offen, am 28. 2. 2127 zulässig, am 2. 3. 2127 unzulässig. Die Grenzen rechnet `Datum.plusJahre`
  (*Lesart*: ‚Jahre‘ von Datum zu Datum, der Beginn ab Anfang dieses Tages, § 903 Satz 1 ABGB).
* **Zwei Jahre Rückstand (`verfall_grenze`):** Eine Verfallsklausel ist nur ab zwei vollen Jahren Bauzinsrückstand zulässig
  (*Lesart*: „wenigstens zwei aufeindanderfolgende Jahre“ als zwei aufeinanderfolgende volle Jahre); `verfall_mono` zeigt für alle Jahreszahlen, dass
  eine Verfallsklausel mit höherer Schwelle (in vollen Jahren) nie wieder unzulässig wird, wenn die Klausel mit niedrigerer Schwelle zulässig war.
* **Feststehende Mängel schlagen offene Wertungen (`mangel_schlaegt_offen`, `zulaessig_monoton`):** Steht ein Mangel aus den
  Tatsachen fest (zum Beispiel neun Jahre Dauer), ist die Bestellung unzulässig, auch wenn die Frage der auflösenden Bedingung
  oder des Gewichts eines Kündigungsgrundes noch offen ist. Entscheidet man eine offene Wertung, ändert sich ein
  entschiedenes Ergebnis nie (Monotonie in allen Wertungen der Bestellung).
* **Wertsicherung (`bauzins_wertsicherung`):** Eine Wertsicherung über einen allgemeinen Index ist zulässig, die Bindung des
  Ausmaßes an den Wert von Grund und Boden nicht (in der alten Fassung ist jede Wertsicherung unzulässig); fehlen Ausmaß oder Fälligkeit, ist der Bauzins unzulässig. Ob Ausmaß und
  Fälligkeit bestimmt sind, ist eine `Wertung`: Ist sie offen, ist das Ergebnis offen, außer ein anderer Mangel oder die
  verbotene Grundwertbindung steht fest (`bauzins_offen`).
* **Bescheinigung (`bescheinigung_grenze`, `bescheinigung_frueherer_antrag`):** Die Bescheinigung nach § 13 ist im Beispiel am
  Tag drei Monate nach ihrem Datum noch jung genug, am Tag danach nicht mehr; fällt dieser Tag auf einen freien Tag, ist der
  Antrag am nächsten Werktag `offen`. Für gültige Kalendertage gilt: War die Bescheinigung beim späteren Antrag im
  rechnerischen Alter, war sie es auch bei jedem früheren Antrag, an dem sie schon existierte.
* **Alte Baurechte (`alte_grenzen`):** Ein vor dem 1. Juli 1990 bestelltes Baurecht wird an 30 bis 80 Jahren Dauer gemessen,
  an § 2 (Eigentümer) und an der alten Fassung des § 3 Abs 2 (keine Wertsicherung); liegen Vertrag und Eintragung auf
  verschiedenen Seiten des Stichtags, gilt ein Ergebnis nur bei Übereinstimmung beider Fassungen.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026. Nach der Behebung der Review-Befunde die geänderten Definitionen (`erloschenDurchZeit`, `dauerZulaessig`, `maengel`, `tatsachenOk`, `zulaessigIn`): 35 Mutanten, 28 gültig, 28 getötet, 7 ungültig. Die übrigen Definitionen (Stand des Pakets): keine Überlebenden. Ohne brechenden Mutanten: `zulaessig_regime` und `verfall_mono` (Struktureigenschaften).

23. Dezember 2026 (Issue #963), `-j 1`: `bauzinsZulaessig`, `maengel`, `tatsachenOk`, `keinListenmangelFeststehend`, `zulaessigIn`,
`entschieden` (dieses Modul): 47 Mutanten, 39 gültig, 37 getötet, 2 überlebt, 8 ungültig. Die beiden Überlebenden vertauschen die Argumente von
`Wertung.und` (kommutativ, gleichwertig). In `BauRG/Erloeschen.lean`: `tilgungsartPasst`, `pfandsicherheitErfuellt`: 17 Mutanten, alle getötet.

## Nicht modelliert

* Was die §§ 5 Abs 1 und Abs 2 Sätze 2 bis 4, 6, 6a, 8, 10 bis 12 regeln, steht in `BauRG/Rechtsstellung.lean`; § 13 Satz 1 und § 21 in
  `BauRG/Verfahren.lean`; § 19 in `BauRG/Wert.lean`.
* Vertragliche Veräußerungsbeschränkungen, die ein Zuwiderhandeln mit dem Erlöschen sanktionieren (RS0118459): Das Modell kennt sie nur als Teil der Wertung `weitererBeendigungsgrund`; Beschränkungen ohne diese Sanktion sind zulässig (RS0052496, RS0110788) und nicht modelliert. `nurTeilEinesGebaeudes` ist die Abgrenzung nach RS0134681 (bautechnisch) als Eingabe; die bautechnischen Kriterien selbst sind nicht modelliert.
* Verlängerung des Baurechts während des Bestehens (RS0103290) und Eigentümer-Baurecht (RS0108048).
* Ob ein Vertragswortlaut eine auflösende Bedingung, einen unbestimmten Endtermin oder ein Kündigungsrecht enthält: Das
  ist Auslegung; das Modell nimmt die Wertungen als Eingabe.
* Die Aufspaltung der Kündigungsvereinbarung in Tatsache und Gewicht (siehe Spannungen) und Verfallsklauseln, die nicht auf
  aufeinanderfolgende Jahre abstellen: `verfallNachJahren` zählt aufeinanderfolgende volle Jahre; ob die Klausel das verlangt,
  ist Eingabe. Ob ein Rückstand von zwei nicht aufeinanderfolgenden Jahren genügt, ist nicht modelliert.
* Welche der beiden Lesarten zum Endtag richtig ist (siehe § 903 ABGB oben); ein Vertrag, der das Erlöschen ausdrücklich auf
  Beginn oder Ablauf des Tages legt, ist keine Eingabe.
* Die Heilung alter Wertsicherungsvereinbarungen ab dem 1. Juli 1990 und die Erhöhung des Bauzinses (Art. III) stehen in
  `BauRG/Uebergang1990.lean`; diese Prüfung beurteilt die Bestellung nach der Fassung am Bestellungstag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 5 Abs 2 Satz 1, 13 Satz 2 BauRG (alte und neue Fassung), OGH RS0052489, RS0118459, RS0118460, RS0052476 | `zulaessig_ja_gdw`, `mangel_schlaegt_offen`, `zulaessig_monoton`, `bauzins_offen`, `dauer_grenzen`, `alte_grenzen`, `bescheinigung_grenze`

namespace AustrianLawLean.BauRG.Bestellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (entscheideWertung entscheideWertung_verfeinert)
open AustrianLawLean.BauRG.Regime

/-! ## Die Eingabe -/

/-- Art der Wertsicherung des Bauzinses (§ 3 Abs 2 zweiter Halbsatz). `wertGrundstueck`: das Ausmaß des Bauzinses wird
    durch die Bezugnahme auf den Wert von Grund und Boden bestimmt; `sonstige`: jede andere Bindung (etwa an einen
    Verbraucherpreisindex). -/
inductive Wertsicherung where
  | keine
  | sonstige
  | wertGrundstueck
  deriving DecidableEq, Repr

/-- Der Bauzins als Entgelt für die Bestellung (§ 3 Abs 2): Ausmaß und Fälligkeit müssen bestimmt sein. Ob eine Klausel das
    erfüllt, ist Auslegung (`Wertung`); die Art der Wertsicherung ist eine Tatsache des Vertrags. -/
structure Bauzins where
  ausmassBestimmt : Wertung
  faelligkeitBestimmt : Wertung
  wertsicherung : Wertsicherung
  deriving DecidableEq, Repr

/-- Ein Baurechtsvertrag, soweit die §§ 1, 3, 4 und 5 Abs 2 ihn bestimmen (§ 1 Abs 1: das dingliche, veräußerliche und vererbliche
    Recht, auf oder unter der Bodenfläche ein Bauwerk zu haben). Keine Voreinstellungen: Tatsachen sind Pflichtfelder, die
    Auslegungsfragen sind `Wertung`en.
    @key 10001732/p1/abs1 -/
structure Bestellung where
  /-- Tag der Bestellung (des Baurechtsvertrags); mit `eintragung` entscheidet er das Regime (`Regime.regime`). -/
  vertrag : Datum
  /-- § 5 Abs 1: Tag der bücherlichen Eintragung (`none`: nicht bekannt). -/
  eintragung : Option Datum
  /-- § 2 der alten Fassung; seit 1990 ohne Bedeutung. -/
  grundeigentuemer : Grundeigentuemer
  /-- Tag des Beginns der Dauer. -/
  beginn : Datum
  /-- Tag, an dem das Baurecht nach dem Vertrag erlischt (Ende der Dauer). -/
  ende : Datum
  /-- § 3 Abs 2: der Bauzins, falls das Entgelt in wiederkehrenden Leistungen besteht (`none`: kein Bauzins). -/
  bauzins : Option Bauzins
  /-- § 4 Abs 2: der Vertrag lässt das Erlöschen wegen Verzugs eintreten, wenn der Bauzins für mindestens so viele
      aufeinanderfolgende volle Jahre rückständig ist (`none`: keine Verfallsklausel; `some 0`: schon beim kleinsten Rückstand). -/
  verfallNachJahren : Option Nat
  /-- § 1 Abs 3 mit RS0134681: Ist das Baurecht auf einen Teil eines Gebäudes (Stockwerk) beschränkt? Die Abgrenzung zum
      selbständigen Gebäude ist bautechnisch, daher `Wertung`. -/
  nurTeilEinesGebaeudes : Wertung
  /-- § 5 Abs 2 Satz 1: Das Baurecht soll an einem Teil eines Grundbuchskörpers begründet werden (nicht: bloß eine räumlich
      begrenzte Nutzungsbefugnis bei einem Baurecht an der ganzen Liegenschaft, RS0115311). -/
  nurTeilEinesGrundbuchskoerpers : Bool
  /-- § 4 Abs 1 mit RS0118459 und RS0052476: Enthält der Vertrag eine auflösende Bedingung (oder einen unbestimmten
      Endtermin) im Sinn des § 4 Abs 1? Auslegung, daher `Wertung`. -/
  aufloesendeBedingung : Wertung
  /-- RS0052489, RS0118459, RS0118460, RS0118461: Enthält der Vertrag eine Kündigungs- oder Verwirkungsmöglichkeit über § 4 Abs 2
      hinaus, die das Gewicht des § 4 Abs 2 nicht erreicht? Nur der Streitrichter beurteilt das (RS0118460); `ja`:
      Möglichkeit ohne dieses Gewicht vereinbart, `nein`: keine solche Möglichkeit, `offen`: unentschieden. -/
  weitererBeendigungsgrund : Wertung
  deriving Repr

/-! ## Die einzelnen Voraussetzungen -/

/-- **Die eine Lesart zum Endtag:** Ist die vereinbarte Zeit am Tag `tag` abgelaufen? Vor dem Endtag nein, danach ja; am Endtag
    selbst `offen` (ob das Baurecht mit Beginn oder Ablauf dieses Tages erlischt, sagt das Gesetz nicht, und eine Entscheidung dazu
    fand sich nicht). Daneben erlischt es auch durch Löschung. Dauer (`dauerZulaessig`) und Heimfall
    (`Rechtsstellung.bauwerkEigentuemer`) benutzen dieselbe Funktion. Die Daten müssen gültige Kalendertage sein. -/
def erloschenDurchZeit (ende tag : Datum) : Wertung :=
  if Datum.lt tag ende then .nein else if Datum.lt ende tag then .ja else .offen

/-- § 3 (Abs 1) in der jeweiligen Fassung: Die Dauer ist nicht kürzer als zehn und nicht länger als hundert Jahre, vor 1990 nicht
    kürzer als dreißig und nicht länger als achtzig (`Regime.dauerGrenzen`). Nicht zu kurz: Am Tag vor dem Ende der Mindestfrist
    ist das Baurecht noch nicht erloschen; nicht zu lang: am Tag, an dem die Höchstfrist endet, ist es erloschen
    (`erloschenDurchZeit`, also `offen` an den Tagen, an denen die Lesart zum Endtag entscheidet). Die Fristen rechnet
    `Datum.plusJahre` (mit Klemmregel); ungültige Kalendertage: `nein`. Eingabe ist der im Vertrag genannte Endtag: Eine nach Jahren
    bemessene Bestellung ‚auf hundert Jahre‘ hält die Höchstdauer schon nach dem Wortlaut ein, ohne dass es auf den Endtag ankommt.
    @key 10001732/p3/abs1 -/
def dauerZulaessig (f : Fassung) (beginn ende : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (beginn.gueltig && ende.gueltig))
    (Wertung.und (Wertung.nicht (erloschenDurchZeit ende (Datum.vortag (Datum.plusJahre beginn (dauerGrenzen f).1))))
      (erloschenDurchZeit ende (Datum.plusJahre beginn (dauerGrenzen f).2)))

/-- § 3 Abs 2: Ausmaß und Fälligkeit bestimmt. Neu: das Ausmaß nicht durch die Bezugnahme auf den Wert von Grund und Boden
    bestimmt. Alt (`NOR12023174`): ‚unabhängig von ungewissen künftigen Ereignissen bestimmt‘, jede Wertsicherung ist damit
    ausgeschlossen (RS0052469, zur alten Fassung). Ohne Bauzins gibt es nichts zu prüfen. Eine nach der Fassung verbotene
    Wertsicherung ist `nein`, auch wenn Ausmaß oder Fälligkeit offen sind.
    @key 10001732/p3/abs2 -/
def bauzinsZulaessig (f : Fassung) : Option Bauzins → Wertung
  | none => .ja
  | some b => Wertung.und (Wertung.und b.ausmassBestimmt b.faelligkeitBestimmt)
      (Wertung.ofBool (match f with
       | .alt => b.wertsicherung == .keine
       | .neu => b.wertsicherung != .wertGrundstueck))

/-- § 4 Abs 2: Eine Verfallsklausel wegen Bauzinsverzugs ist nur zulässig, wenn sie einen Rückstand von wenigstens zwei
    aufeinanderfolgenden Jahren verlangt (*Lesart:* in vollen Jahren; das RIS schreibt „aufeindanderfolgende“). Keine Klausel: nichts zu beanstanden.
    Der Wortlaut ist vor und nach 1990 gleich.
    @key 10001732/p4/abs2 -/
def verfallZulaessig : Option Nat → Bool
  | none => true
  | some n => decide (2 ≤ n)

/-- § 1 Abs 2: Kann sich das Baurecht auf diesen Teil des Grundstücks erstrecken? Für das Bauwerk selbst erforderlich: ja; sonst,
    wenn er für dessen Benützung vorteilhaft ist (Wertung): ja. Ist er das nicht, sagt Abs 2 nichts (`offen`, kein Umkehrschluss).
    @key 10001732/p1/abs2 -/
def flaecheErstreckbar (erforderlich : Bool) (vorteilhaft : Wertung) : Wertung :=
  if erforderlich then .ja else (match vorteilhaft with | .ja => .ja | _ => .offen)

/-- § 13 Satz 2 rechnerisch: Die Bescheinigung ist im Zeitpunkt der Antragstellung nicht älter als drei Monate, wenn der Antrag
    nicht vor ihr und spätestens am Tag drei Monate nach ihrem Datum liegt (`Datum.plusMonate`, mit Klemmregel). -/
def bescheinigungImAlter (bescheinigung antrag : Datum) : Bool :=
  Datum.le bescheinigung antrag && Datum.le antrag (Datum.plusMonate bescheinigung 3)

/-- § 13 Satz 2: `ja` bis zum rechnerischen Grenztag (`bescheinigungImAlter`). Liegt der Antrag danach, aber höchstens am nächsten
    Werktag, wenn der Grenztag ein freier Tag ist, ist es `offen` (*Lesart:* § 903 ABGB bzw. Art 5 EuFrÜb erfasst den Fall eines
    Alters nicht ausdrücklich; `WGG.UebergangBestand.fristBis` rechnet die Verschiebung), sonst `nein`; ein Antrag vor der
    Bescheinigung: `nein`. Die Daten müssen gültige Kalendertage sein; die Funktion prüft das nicht.
    @key 10001732/p13/t1/satz2 -/
def bescheinigungAktuell (bescheinigung antrag : Datum) : Wertung :=
  if Datum.le bescheinigung antrag then
    WGG.UebergangBestand.fristBis (Datum.folgetag (Datum.plusMonate bescheinigung 3)) (Datum.plusMonate bescheinigung 3) antrag
  else .nein

/-! ## Die Prüfung der Bestellung -/

/-- Die feststehenden Mängel einer Bestellung aus Tatsachen und aus den entschiedenen Wertungen zu Dauer, Bauzins und
    Gebäudeteil. § 4 Abs 1 (auflösende Bedingung, Kündigungsgrund) gehört nicht zu dieser Liste, er wirkt nur in `zulaessigIn`. -/
inductive Mangel where
  /-- § 3 Abs 1. -/
  | dauer
  /-- § 3 Abs 2. -/
  | bauzins
  /-- § 4 Abs 2. -/
  | verfallsklausel
  /-- § 1 Abs 3. -/
  | gebaeudeteil
  /-- § 5 Abs 2 Satz 1. -/
  | grundbuchskoerperteil
  /-- § 2 der alten Fassung. -/
  | grundeigentuemer
  deriving DecidableEq, Repr

/-- Alle feststehenden Mängel in der Fassung `f`, in der Reihenfolge der Paragraphen.
    @key 10001732/p1/abs3
    @key 10001732/p5/abs2/satz1 -/
def maengel (f : Fassung) (b : Bestellung) : List Mangel :=
  (if dauerZulaessig f b.beginn b.ende != .nein then [] else [Mangel.dauer]) ++
  (if bauzinsZulaessig f b.bauzins != .nein then [] else [Mangel.bauzins]) ++
  (if verfallZulaessig b.verfallNachJahren then [] else [Mangel.verfallsklausel]) ++
  (if b.nurTeilEinesGebaeudes != .ja then [] else [Mangel.gebaeudeteil]) ++
  (if b.nurTeilEinesGrundbuchskoerpers then [Mangel.grundbuchskoerperteil] else []) ++
  (if grundeigentuemerBefugt f b.grundeigentuemer then [] else [Mangel.grundeigentuemer])

/-- Die Voraussetzungen, die allein aus Tatsachen folgen: Verfallsklausel (§ 4 Abs 2), ganzer Grundbuchskörper (§ 5 Abs 2) und
    Eigentümer (§ 2 der alten Fassung). Keine Wertung geht ein. -/
def tatsachenOk (f : Fassung) (b : Bestellung) : Bool :=
  verfallZulaessig b.verfallNachJahren && !b.nurTeilEinesGrundbuchskoerpers && grundeigentuemerBefugt f b.grundeigentuemer

/-- Kein Mangel der Liste `Mangel` steht fest (`maengel_leer_gdw`): Dauer und Bauzins sind nicht `nein`, ein Gebäudeteil ist
    nicht bejaht, die reinen Tatsachen passen. Offene Wertungen zählen nicht als Mangel. § 4 Abs 1 ist nicht geprüft: Auch ohne
    Mangel der Liste ist eine Bestellung mit auflösender Bedingung unzulässig (`zulaessigIn`). -/
def keinListenmangelFeststehend (f : Fassung) (b : Bestellung) : Bool :=
  (dauerZulaessig f b.beginn b.ende != .nein) && (bauzinsZulaessig f b.bauzins != .nein) &&
    (b.nurTeilEinesGebaeudes != .ja) && tatsachenOk f b

/-- Prüfung in einer Fassung: `ja` nur, wenn alle Tatsachen passen, die Dauer sicher passt, der Bauzins sicher zulässig ist, kein
    Gebäudeteil vorliegt und beide Fragen zu § 4 Abs 1 verneint sind; `nein`, sobald ein Mangel feststeht oder eine Wertung gegen
    die Bestellung entschieden ist (auch wenn andere offen sind); sonst `offen`. § 4 Abs 1 und 2 hängen an der Auslegung
    (RS0118459, RS0118460), daher keine `Bool`-Antwort.
    @key 10001732/p4/abs1 -/
def zulaessigIn (f : Fassung) (b : Bestellung) : Wertung :=
  Wertung.und (dauerZulaessig f b.beginn b.ende)
    (Wertung.und (bauzinsZulaessig f b.bauzins)
      (Wertung.und (Wertung.nicht b.nurTeilEinesGebaeudes)
        (Wertung.und (Wertung.ofBool (tatsachenOk f b))
          (Wertung.und (Wertung.nicht b.aufloesendeBedingung) (Wertung.nicht b.weitererBeendigungsgrund)))))

/-- **Ergebnis der Prüfung der Bestellung** nach der Fassung am Bestellungstag (`Regime.regime`, `Regime.unterRegime`). Ob ein
    alter Index seit dem 1. Juli 1990 wirksam ist, ist eine andere Frage (`Uebergang1990.wertsicherungWirksam`). -/
def zulaessig (b : Bestellung) : Wertung :=
  unterRegime (regime b.vertrag b.eintragung) (fun f => zulaessigIn f b)

/-! ## Sätze -/

theorem maengel_leer_gdw (f : Fassung) (b : Bestellung) : maengel f b = [] ↔ keinListenmangelFeststehend f b = true := by
  unfold maengel keinListenmangelFeststehend tatsachenOk
  by_cases h1 : (dauerZulaessig f b.beginn b.ende != .nein) = true <;>
    by_cases h2 : (bauzinsZulaessig f b.bauzins != .nein) = true <;>
    by_cases h3 : verfallZulaessig b.verfallNachJahren = true <;>
    by_cases h4 : (b.nurTeilEinesGebaeudes != .ja) = true <;>
    by_cases h5 : b.nurTeilEinesGrundbuchskoerpers = true <;>
    by_cases h6 : grundeigentuemerBefugt f b.grundeigentuemer = true <;> simp_all

/-- **Satz (feststehender Mangel schlägt offene Wertungen):** Steht in beiden Fassungen ein Mangel der Liste `Mangel` fest, ist das
    Ergebnis `nein`, wie auch immer die übrigen Wertungen stehen, auch `offen`. -/
theorem mangel_schlaegt_offen (b : Bestellung) (ha : keinListenmangelFeststehend .alt b = false)
    (hn : keinListenmangelFeststehend .neu b = false) : zulaessig b = Wertung.nein := by
  have e : ∀ f, keinListenmangelFeststehend f b = false → zulaessigIn f b = Wertung.nein := by
    intro f h
    unfold keinListenmangelFeststehend at h
    unfold zulaessigIn
    revert h
    cases dauerZulaessig f b.beginn b.ende <;> cases bauzinsZulaessig f b.bauzins <;> cases b.nurTeilEinesGebaeudes <;>
      cases tatsachenOk f b <;> cases b.aufloesendeBedingung <;> cases b.weitererBeendigungsgrund <;>
      simp [Wertung.und, Wertung.nicht, Wertung.ofBool]
  unfold zulaessig
  cases regime b.vertrag b.eintragung <;> simp [unterRegime, e .alt ha, e .neu hn]

/-- **Satz (`ja` genau bei sauberen Tatsachen, sicher passender Dauer, sicher zulässigem Bauzins, keinem Gebäudeteil und zwei
    verneinten Fragen zu § 4 Abs 1):** in jeder Fassung. -/
theorem zulaessig_ja_gdw (f : Fassung) (b : Bestellung) :
    zulaessigIn f b = Wertung.ja ↔
      (dauerZulaessig f b.beginn b.ende = Wertung.ja ∧ bauzinsZulaessig f b.bauzins = Wertung.ja ∧
        b.nurTeilEinesGebaeudes = Wertung.nein ∧ tatsachenOk f b = true ∧
        b.aufloesendeBedingung = Wertung.nein ∧ b.weitererBeendigungsgrund = Wertung.nein) := by
  unfold zulaessigIn
  cases dauerZulaessig f b.beginn b.ende <;> cases bauzinsZulaessig f b.bauzins <;> cases b.nurTeilEinesGebaeudes <;>
    cases tatsachenOk f b <;> cases b.aufloesendeBedingung <;> cases b.weitererBeendigungsgrund <;>
    simp [Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Satz (`offen` genau bei keinem feststehenden Mangel, keiner bejahten Frage zu § 4 Abs 1 und mindestens einem offenen
    Punkt: Dauer am Endtag, Bauzins, Gebäudeteil oder § 4 Abs 1):** in jeder Fassung. Mit `zulaessig_ja_gdw` ist damit jeder
    Ausgang beschrieben (alles andere ist `nein`). -/
theorem zulaessig_offen_gdw (f : Fassung) (b : Bestellung) :
    zulaessigIn f b = Wertung.offen ↔
      (keinListenmangelFeststehend f b = true ∧ b.aufloesendeBedingung ≠ Wertung.ja ∧ b.weitererBeendigungsgrund ≠ Wertung.ja ∧
        (dauerZulaessig f b.beginn b.ende = Wertung.offen ∨ bauzinsZulaessig f b.bauzins = Wertung.offen ∨
          b.nurTeilEinesGebaeudes = Wertung.offen ∨ b.aufloesendeBedingung = Wertung.offen ∨
          b.weitererBeendigungsgrund = Wertung.offen)) := by
  unfold zulaessigIn keinListenmangelFeststehend
  cases dauerZulaessig f b.beginn b.ende <;> cases bauzinsZulaessig f b.bauzins <;> cases b.nurTeilEinesGebaeudes <;>
    cases tatsachenOk f b <;> cases b.aufloesendeBedingung <;> cases b.weitererBeendigungsgrund <;>
    simp [Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- **Satz (Regime entscheidet):** Bei Vertrag und Eintragung ab dem Stichtag gilt die neue Fassung, davor die alte. -/
theorem zulaessig_regime (b : Bestellung) :
    (regime b.vertrag b.eintragung = .neu → zulaessig b = zulaessigIn .neu b) ∧
    (regime b.vertrag b.eintragung = .alt → zulaessig b = zulaessigIn .alt b) ∧
    (regime b.vertrag b.eintragung = .offen → zulaessigIn .alt b ≠ zulaessigIn .neu b → zulaessig b = .offen) := by
  unfold zulaessig
  refine ⟨fun h => ?_, fun h => ?_, fun h h2 => ?_⟩ <;> rw [h]
  · rfl
  · rfl
  · simp [unterRegime, h2]

/-- Die Bestellung, nachdem die offenen Wertungen nach den Vorgaben `aus`, `fae`, `teil`, `bed` und `grund` entschieden sind
    (`entscheideWertung`: bereits entschiedene bleiben, `offen` als Vorgabe lässt offen). Die Tatsachen bleiben gleich. -/
def entschieden (b : Bestellung) (aus fae teil bed grund : Wertung) : Bestellung :=
  { b with
    bauzins := b.bauzins.map fun z => { z with ausmassBestimmt := entscheideWertung z.ausmassBestimmt aus,
                                                faelligkeitBestimmt := entscheideWertung z.faelligkeitBestimmt fae }
    nurTeilEinesGebaeudes := entscheideWertung b.nurTeilEinesGebaeudes teil
    aufloesendeBedingung := entscheideWertung b.aufloesendeBedingung bed
    weitererBeendigungsgrund := entscheideWertung b.weitererBeendigungsgrund grund }

/-- Entschiedene Wertungen verfeinern den Bauzins. -/
theorem bauzins_monoton (f : Fassung) (z : Option Bauzins) (aus fae : Wertung) :
    Wertung.Verfeinert (bauzinsZulaessig f z)
      (bauzinsZulaessig f (z.map fun z => { z with ausmassBestimmt := entscheideWertung z.ausmassBestimmt aus,
                                                   faelligkeitBestimmt := entscheideWertung z.faelligkeitBestimmt fae })) := by
  cases z with
  | none => exact Wertung.verfeinert_refl _
  | some z =>
    exact Wertung.und_mono (Wertung.und_mono (entscheideWertung_verfeinert _ _) (entscheideWertung_verfeinert _ _))
      (Wertung.verfeinert_refl _)

/-- **Satz (Monotonie):** Entscheidet man offene Wertungen (alle fünf: Ausmaß, Fälligkeit, Gebäudeteil, § 4 Abs 1 zweimal),
    verfeinert sich das Ergebnis; ein entschiedenes Ergebnis ändert sich nicht mehr. -/
theorem zulaessig_monoton (b : Bestellung) (aus fae teil bed grund : Wertung) :
    Wertung.Verfeinert (zulaessig b) (zulaessig (entschieden b aus fae teil bed grund)) := by
  have hm : ∀ {x y x' y' : Wertung}, Wertung.Verfeinert x x' → Wertung.Verfeinert y y' →
      Wertung.Verfeinert (if x = y then x else .offen) (if x' = y' then x' else .offen) := by
    intro x y x' y' hx hy
    cases x <;> cases y <;> cases x' <;> cases y' <;> simp [Wertung.Verfeinert] at hx hy ⊢
  have e : ∀ f, Wertung.Verfeinert (zulaessigIn f b) (zulaessigIn f (entschieden b aus fae teil bed grund)) := by
    intro f
    unfold zulaessigIn
    exact Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono (bauzins_monoton f b.bauzins aus fae)
        (Wertung.und_mono (Wertung.nicht_mono (entscheideWertung_verfeinert _ _))
          (Wertung.und_mono (Wertung.verfeinert_refl _)
            (Wertung.und_mono (Wertung.nicht_mono (entscheideWertung_verfeinert _ _))
              (Wertung.nicht_mono (entscheideWertung_verfeinert _ _))))))
  have h2 : (entschieden b aus fae teil bed grund).vertrag = b.vertrag := rfl
  have h3 : (entschieden b aus fae teil bed grund).eintragung = b.eintragung := rfl
  unfold zulaessig
  rw [h2, h3]
  generalize regime b.vertrag b.eintragung = r
  cases r with
  | alt => exact e .alt
  | neu => exact e .neu
  | offen => exact hm (e .alt) (e .neu)

/-- **Satz (Verfallsklausel, alle Jahre):** Ist eine Verfallsklausel bei `n` vollen Jahren Rückstand zulässig, dann auch bei
    jedem größeren. -/
theorem verfall_mono (n m : Nat) (h : verfallZulaessig (some n) = true) (hnm : n ≤ m) :
    verfallZulaessig (some m) = true := by
  simp only [verfallZulaessig, decide_eq_true_eq] at h ⊢
  omega

/-- **Satz (Bescheinigung im Alter, frühere Anträge):** Ist die Bescheinigung beim Antrag `a'` aktuell und liegt der Antrag `a` nicht
    nach `a'`, aber nicht vor der Bescheinigung, dann war sie auch bei `a` aktuell (für gültige Kalendertage). -/
theorem bescheinigung_frueherer_antrag (b a a' : Datum) (hb : b.gueltig = true) (ha : a.gueltig = true)
    (ha' : a'.gueltig = true) (h' : bescheinigungImAlter b a' = true) (hba : Datum.le b a = true)
    (haa' : Datum.le a a' = true) : bescheinigungImAlter b a = true := by
  unfold bescheinigungImAlter at h' ⊢
  simp only [Bool.and_eq_true] at h' ⊢
  refine ⟨hba, ?_⟩
  have hp : (Datum.plusMonate b 3).gueltig = true := by
    have := Datum.plusMonate_klemmt b 3 hb
    exact this.1
  have e1 := (Datum.le_iff_schluessel a a' ha ha').1 haa'
  have e2 := (Datum.le_iff_schluessel a' _ ha' hp).1 h'.2
  exact (Datum.le_iff_schluessel a _ ha hp).2 (Nat.le_trans e1 e2)

/-- **Satz (nur gültige Kalendertage):** Eine nicht unzulässige Dauer setzt voraus, dass Beginn und Ende gültige Kalendertage
    sind. -/
theorem dauerZulaessig_gueltig (f : Fassung) (beginn ende : Datum) (h : dauerZulaessig f beginn ende ≠ .nein) :
    beginn.gueltig = true ∧ ende.gueltig = true := by
  cases hg : (beginn.gueltig && ende.gueltig) with
  | true => exact Bool.and_eq_true_iff.1 hg
  | false =>
    refine absurd ?_ h
    unfold dauerZulaessig
    rw [hg]
    rfl

/-! ## Beispiele -/

/-- Beispiel: Baurecht auf 99 Jahre ab 1. 3. 2027 mit Bauzins nach einem Verbraucherpreisindex, Verfallsklausel nach zwei
    Jahren Rückstand, ohne auflösende Bedingung und ohne weitere Kündigungsmöglichkeit: zulässig. -/
def muster : Bestellung where
  vertrag := ⟨2027, 2, 1⟩
  eintragung := some ⟨2027, 2, 15⟩
  grundeigentuemer := .sonstiger
  beginn := ⟨2027, 3, 1⟩
  ende := ⟨2126, 3, 1⟩
  bauzins := some ⟨.ja, .ja, .sonstige⟩
  verfallNachJahren := some 2
  nurTeilEinesGebaeudes := .nein
  nurTeilEinesGrundbuchskoerpers := false
  aufloesendeBedingung := .nein
  weitererBeendigungsgrund := .nein

/-- Beispiel aus der Zeit vor 1990: 1975 auf 50 Jahre an einem Grundstück der Gemeinde, fester Bauzins. -/
def muster1975 : Bestellung :=
  { muster with vertrag := ⟨1975, 2, 1⟩, eintragung := some ⟨1975, 3, 1⟩, grundeigentuemer := .oeffentlich,
                beginn := ⟨1975, 3, 1⟩, ende := ⟨2025, 3, 1⟩, bauzins := some ⟨.ja, .ja, .keine⟩ }

/-- Nicht-Leerheit von `zulaessig_ja_gdw` und `mangel_schlaegt_offen`: Das Muster ist zulässig; mit offener Wertung ohne
    Mangel `offen`; mit einem Mangel (Dauer neun Jahre) `nein`, auch bei offener Wertung. -/
theorem ausgaenge :
    zulaessig muster = .ja ∧
    zulaessig { muster with aufloesendeBedingung := .offen } = .offen ∧
    zulaessig { muster with aufloesendeBedingung := .ja } = .nein ∧
    zulaessig { muster with ende := ⟨2036, 3, 1⟩, weitererBeendigungsgrund := .offen } = .nein ∧
    zulaessig { muster with ende := ⟨2127, 3, 1⟩ } = .offen := by decide

/-- **Satz (alte und neue Fassung):** Das Baurecht von 1975 auf 50 Jahre ist zulässig, obwohl der Eigentümer eine Gemeinde ist und
    die Fassung alt; auf 20 Jahre wäre es nach der alten Fassung unzulässig (heute zulässig), eine Privatperson durfte es nicht
    begründen, ein indexierter Bauzins war unzulässig. Liegt der Vertrag vor, die Eintragung nach dem Stichtag, ist das Ergebnis
    nur bei Übereinstimmung entschieden. -/
theorem alte_grenzen :
    zulaessig muster1975 = .ja ∧
    zulaessig { muster1975 with ende := ⟨1995, 3, 1⟩ } = .nein ∧
    zulaessigIn .neu { muster1975 with ende := ⟨1995, 3, 1⟩ } = .ja ∧
    zulaessig { muster1975 with grundeigentuemer := .sonstiger } = .nein ∧
    zulaessig { muster1975 with bauzins := some ⟨.ja, .ja, .sonstige⟩ } = .nein ∧
    zulaessig { muster1975 with eintragung := some ⟨1990, 8, 1⟩ } = .ja ∧
    zulaessig { muster1975 with eintragung := some ⟨1990, 8, 1⟩, ende := ⟨1995, 3, 1⟩ } = .offen ∧
    zulaessig { muster1975 with eintragung := none } = .ja := by decide

/-- Beispiel zu `maengel_leer_gdw`: Das Muster hat keinen Mangel; mit zwei Mängeln die erwartete Liste. -/
theorem maengel_beispiele :
    maengel .neu muster = [] ∧
    maengel .neu { muster with ende := ⟨2036, 3, 1⟩, verfallNachJahren := some 1 } = [.dauer, .verfallsklausel] ∧
    maengel .neu { muster with nurTeilEinesGebaeudes := .ja, nurTeilEinesGrundbuchskoerpers := true } =
      [.gebaeudeteil, .grundbuchskoerperteil] ∧
    maengel .neu { muster with bauzins := some ⟨.ja, .ja, .wertGrundstueck⟩ } = [.bauzins] ∧
    maengel .alt muster = [.dauer, .bauzins, .grundeigentuemer] := by decide

/-- **§ 3 Abs 1, beide Seiten jeder Grenze:** mit Ende am Tag zehn Jahre nach dem Beginn zulässig, einen Tag davor offen (je nach
    Lesart zum Endtag), zwei Tage davor nicht; mit Ende am Tag hundert Jahre nach dem Beginn offen, einen Tag davor zulässig, einen
    Tag danach nicht. Alt: dreißig und achtzig Jahre ebenso. -/
theorem dauer_grenzen :
    dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ = .ja ∧ dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2037, 2, 28⟩ = .offen ∧
    dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2037, 2, 27⟩ = .nein ∧
    dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2127, 2, 28⟩ = .ja ∧ dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2127, 3, 1⟩ = .offen ∧
    dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2127, 3, 2⟩ = .nein ∧
    dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨2005, 3, 1⟩ = .ja ∧ dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨2005, 2, 28⟩ = .offen ∧
    dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨2005, 2, 27⟩ = .nein ∧
    dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨2055, 2, 28⟩ = .ja ∧ dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨2055, 3, 1⟩ = .offen ∧
    dauerZulaessig .alt ⟨1975, 3, 1⟩ ⟨2055, 3, 2⟩ = .nein := by decide

/-- **§ 3 Abs 1, Nicht-Leerheit von `dauerZulaessig_gueltig`:** Ein Beginn am 30. 2. 2027 oder ein Ende am 32. 3. 2037 ist kein
    Kalendertag; die Dauer gilt nicht als zulässig, obwohl sie (mit der Klemmregel gerechnet) zehn Jahre betrüge. -/
theorem dauer_ungueltige_daten :
    dauerZulaessig .neu ⟨2027, 2, 30⟩ ⟨2037, 3, 1⟩ = .nein ∧ dauerZulaessig .neu ⟨2027, 3, 1⟩ ⟨2037, 3, 32⟩ = .nein := by decide

/-- **§ 4 Abs 2, beide Seiten:** zwei Jahre Rückstand genügen, eines nicht; ohne Klausel ist nichts zu beanstanden. -/
theorem verfall_grenze :
    verfallZulaessig (some 2) = true ∧ verfallZulaessig (some 1) = false ∧ verfallZulaessig (some 0) = false ∧
    verfallZulaessig none = true := by decide

/-- **§ 3 Abs 2, beide Seiten:** neu: Index ja, Bindung an den Grundwert nein, verneinte Bestimmtheit von Fälligkeit oder Ausmaß
    nein, kein Bauzins ja; alt: nur der feste Bauzins. -/
theorem bauzins_wertsicherung :
    bauzinsZulaessig .neu (some ⟨.ja, .ja, .keine⟩) = .ja ∧ bauzinsZulaessig .neu (some ⟨.ja, .ja, .sonstige⟩) = .ja ∧
    bauzinsZulaessig .neu (some ⟨.ja, .ja, .wertGrundstueck⟩) = .nein ∧
    bauzinsZulaessig .neu (some ⟨.nein, .ja, .keine⟩) = .nein ∧ bauzinsZulaessig .neu (some ⟨.ja, .nein, .keine⟩) = .nein ∧
    bauzinsZulaessig .neu none = .ja ∧
    bauzinsZulaessig .alt (some ⟨.ja, .ja, .keine⟩) = .ja ∧ bauzinsZulaessig .alt (some ⟨.ja, .ja, .sonstige⟩) = .nein ∧
    bauzinsZulaessig .alt (some ⟨.ja, .ja, .wertGrundstueck⟩) = .nein ∧
    bauzinsZulaessig .alt (some ⟨.nein, .ja, .keine⟩) = .nein ∧ bauzinsZulaessig .alt none = .ja ∧
    bauzinsZulaessig .alt (some ⟨.offen, .ja, .keine⟩) = .offen ∧ bauzinsZulaessig .alt (some ⟨.offen, .ja, .sonstige⟩) = .nein := by
  decide

/-- **Offene Bestimmtheit (Nicht-Leerheit von `zulaessig_offen_gdw` und `zulaessig_monoton`):** Ist offen, ob das Ausmaß, die
    Fälligkeit oder die Grenze zum Gebäudeteil passt, ist das Ergebnis offen; die verbotene Grundwertbindung ist auch dann
    `nein`; entscheidet man die Wertung, folgt `ja` oder `nein`. -/
theorem bauzins_offen :
    zulaessig { muster with bauzins := some ⟨.offen, .ja, .sonstige⟩ } = .offen ∧
    zulaessig { muster with bauzins := some ⟨.ja, .offen, .sonstige⟩ } = .offen ∧
    zulaessig { muster with nurTeilEinesGebaeudes := .offen } = .offen ∧
    zulaessig { muster with bauzins := some ⟨.offen, .offen, .wertGrundstueck⟩ } = .nein ∧
    zulaessig { muster with bauzins := some ⟨.offen, .ja, .sonstige⟩, aufloesendeBedingung := .ja } = .nein ∧
    zulaessig (entschieden { muster with bauzins := some ⟨.offen, .ja, .sonstige⟩ } .ja .offen .offen .offen .offen) = .ja ∧
    zulaessig (entschieden { muster with bauzins := some ⟨.offen, .ja, .sonstige⟩ } .nein .offen .offen .offen .offen) = .nein ∧
    zulaessig (entschieden { muster with nurTeilEinesGebaeudes := .offen } .offen .offen .ja .offen .offen) = .nein ∧
    maengel .neu { muster with bauzins := some ⟨.offen, .ja, .sonstige⟩, nurTeilEinesGebaeudes := .offen } = [] := by decide

/-- **§ 1 Abs 2:** erforderliche Fläche immer, sonst nur bei bejahter Vorteilhaftigkeit, sonst offen. -/
theorem flaeche_beispiele :
    flaecheErstreckbar true .nein = .ja ∧ flaecheErstreckbar false .ja = .ja ∧ flaecheErstreckbar false .offen = .offen ∧
    flaecheErstreckbar false .nein = .offen := by decide

/-- **§ 13 Satz 2, beide Seiten:** Bescheinigung vom 31. 12. 2026: am 31. 3. 2027 (drei Monate danach, Mittwoch) aktuell, am
    1. 4. 2027 nicht mehr; Bescheinigung vom 30. 11. 2026: Klemmregel, Ende 28. 2. 2027 (Sonntag), am 1. 3. offen, am 2. 3. nein;
    ein Antrag vor der Bescheinigung: nein. -/
theorem bescheinigung_grenze :
    bescheinigungAktuell ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ = .ja ∧
    bescheinigungAktuell ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = .ja ∧ bescheinigungAktuell ⟨2026, 12, 31⟩ ⟨2027, 4, 1⟩ = .nein ∧
    bescheinigungAktuell ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .ja ∧ bescheinigungAktuell ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .offen ∧
    bescheinigungAktuell ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = .nein ∧ bescheinigungAktuell ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ = .nein ∧
    bescheinigungImAlter ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ = true ∧ bescheinigungImAlter ⟨2027, 1, 5⟩ ⟨2027, 1, 4⟩ = false := by decide

end AustrianLawLean.BauRG.Bestellung
