import AustrianLawLean.GmbHG.Gruendung
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.GesellschafterGeschaeftsfuehrer
import AustrianLawLean.FlexKapGG.Anteile
import AustrianLawLean.WiEReG.Eigentuemer

/-!
# Fall 5.2: Zwei Freundinnen gründen eine FlexCo

## Sachverhalt

Nora und Selma gründen am 4. Dezember 2026 eine Flexible Kapitalgesellschaft („Nora & Selma Werkstatt
FlexCo“) mit Sitz in Wien. Sie wollen Software für Handwerksbetriebe bauen. Stammkapital 10 000 Euro,
Stammeinlagen je 5 000 Euro in bar; sie zahlen je 2 500 Euro ein. Beide sind Geschäftsführerinnen. Der
Gesellschaftsvertrag wird vor einer Notarin errichtet. Der Vertrag sieht vor, dass Beschlüsse auch
schriftlich und in Textform (E-Mail) gefasst werden können, ohne dass alle einverstanden sein müssen,
und er sieht Unternehmenswert-Anteile für Mitarbeiterinnen vor.

Im Februar 2027 stellt die Gesellschaft Ida ein, die erste Mitarbeiterin. Ida übernimmt einen
Unternehmenswert-Anteil von 200 Euro, voll eingezahlt. Sie bekam die Informationen drei Wochen vor der
Zeichnung, gegen Bestätigung. Im Mai 2027 soll der Gesellschaftsvertrag geändert werden (Erweiterung des
Unternehmensgegenstands); Nora ist dafür, Selma dagegen, und beide stimmen per E-Mail ab. Ida
darf ihren Unternehmenswert-Anteil später in Schriftform übertragen.

Fragen: Ist die Gründung in Ordnung? Kann die Gesellschaft vereinfacht gegründet werden? Wie ist Idas
Beteiligung gestaltet, und hat sie eine Stimme? Wird die Vertragsänderung beschlossen? Wer ist
wirtschaftlicher Eigentümer, und was würde sich ändern, wenn statt zwei Freundinnen mit je 50 % vier mit
je 25 % gründen würden?

## Was der Fall zeigt

Ein Gründungsabend berührt vier Module: GmbHG (Gründung, Beschlüsse), FlexKapGG (Anteile), WiEReG
(wirtschaftliche Eigentümer) und die Geschäftsführer-Folgen (EStG, ASVG, GSVG).

* **Gründung (`gruendung`):** 10 000 Euro Stammkapital, je 2 500 Euro eingezahlt, zusammen 5 000 Euro:
  bestanden. Die vereinfachte Gründung nach § 9a GmbHG, die auch für die FlexCo gilt, steht nur einer
  einzigen Gesellschafterin offen, die zugleich einzige Geschäftsführerin ist; Nora und Selma brauchen
  den Notariatsakt. Zahlen sie je nur 2 000 Euro ein, fehlt die Gesamteinzahlung.
* **Idas Anteil (`ida_unternehmenswert_anteil`):** Der Unternehmenswert-Anteil von 200 Euro liegt weit
  unter 25 % des Stammkapitals, ist voll eingezahlt, die Information kam rechtzeitig (14 Tage nötig,
  21 gegeben). Ida hat keine Stimme und keinen Anspruch auf Mitwirkung beim Gesellschaftsvertrag, außer
  wenn ihre Gewinn- oder Liquidationsrechte geändert werden. Die Schriftform genügt für die Übertragung.
* **Beschluss (`beschluss_vertragsaenderung`):** Die Vertragsänderung braucht drei Viertel der abgegebenen
  Stimmen (§ 50 Abs 1 GmbHG). Mit 500 gegen 500 Stimmen scheitert sie; Ida stimmt nicht mit. Die
  schriftliche Abstimmung in Textform ist bei der FlexCo mit entsprechender Vertragsklausel zulässig,
  ohne dass alle einverstanden sein müssen.
* **Wirtschaftliche Eigentümer (`wirtschaftliche_eigentuemer`):** Nora und Selma halten jede rund 49 %
  des Stammkapitals und sind wirtschaftliche Eigentümerinnen; Ida (unter 2 %) nicht. Die Meldung ist
  binnen vier Wochen nach der Eintragung fällig.
* **Variante vier mal 25 % statt zwei mal 50 % (`variante_vier_mal_25`):** Vier Gründerinnen mit je 25 %
  sind nach Anteilen niemand wirtschaftlicher Eigentümer (es gilt die oberste Führungsebene; so nur
  bis 9. Juli 2027, danach genügen 25 %, siehe `WiEReG.Eigentuemer` `## Spannungen`), keine ist
  wesentlich beteiligt und keine kann eine Dreiviertelmehrheit sperren: jede ist als Geschäftsführerin
  ASVG-Dienstnehmerin mit Lohnsteuer, Arbeitslosenversicherung und Abfertigung neu. Nora und Selma mit
  je 50 % beziehen dagegen Einkünfte aus sonstiger selbständiger Arbeit und sind nach dem GSVG
  versichert. Mit 25,01 % und Dreiviertelmehrheit für Weisungen wäre es genauso
  (`variante_grenze_25_01`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
GmbHG § 3 (`NOR12038606`), § 4 (`NOR40208405`), § 6 (`NOR40258368`), § 6a (`NOR40098230`), § 9a
(`NOR40258369`), § 10 (`NOR40258370`), § 34 (`NOR12023033`), § 39 (`NOR12040500`), § 50
(`NOR12023049`); FlexKapGG § 3 (`NOR40258598`), § 4 (`NOR40258599`), § 5 (`NOR40258600`), § 7
(`NOR40258602`), § 9 (`NOR40258604`), § 11 (`NOR40258606`), § 12 (`NOR40258607`); WiEReG § 2
(`NOR40254708`), § 5 (`NOR40281497`); EStG § 22 (`NOR40254896`), § 25 (`NOR40280833`); ASVG § 4
(`NOR40242654`); GSVG § 2 (`NOR40264392`); AlVG § 1 (`NOR40269857`); BMSVG § 1 (`NOR40232291`).

## Nicht modelliert

* Firma, Sitz und Unternehmensgegenstand im Einzelnen, Gründungskosten, Firmenbuchanmeldung, Prokura.
* Steuern der Mitarbeiterbeteiligung (Lohnsteuer auf den Vorteil, Kapitalertragsteuer), Dienstvertrag
  der Mitarbeiterin, Kommunalsteuer und Dienstgeberbeitrag der Geschäftsführerbezüge.
* Das Mitverkaufsrecht Idas bei Noras Verkauf (§ 10 FlexKapGG; gerechnet ist es in
  `FlexKapGG.Anteile`): hier nur, wenn Nora und Selma ihre Anteile mehrheitlich verkaufen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.FlexCo

open GmbHG.Gruendung GmbHG.Gesellschafter FlexKapGG.Anteile WiEReG.Eigentuemer

/-- Der Gesellschaftsvertrag: je 5 000 Euro bar, je 2 500 Euro eingezahlt, Notariatsakt. -/
def vertrag : Vertrag where
  firma := true
  sitz := true
  gegenstand := true
  stammkapitalAngabe := some 1000000
  einlagen := [bareinlage 500000 250000, bareinlage 500000 250000]
  form := .notariatsakt

/-- Teil 1: Die Gründung besteht die Prüfung nach §§ 4, 6, 6a, 10 GmbHG mit den Mindestbeträgen der
    FlexKapG; ohne Notariatsakt, mit nur 2 000 Euro Einzahlung je Gesellschafterin und als vereinfachte
    Gründung gäbe es Mängel. -/
theorem gruendung :
    maengelFlex vertrag = [] ∧
    maengelFlex { vertrag with form := .elektronischIdentifiziert } = [.formfehler] ∧
    maengelFlex { vertrag with einlagen := [bareinlage 500000 200000, bareinlage 500000 200000] } =
      [.einzahlungZuGering] ∧
    vereinfachtMoeglich { vertrag with vereinfachtVoraussetzungen := true } = false := by
  decide

/-- Idas Unternehmenswert-Anteil: 200 Euro, voll eingezahlt. -/
def idasAnteil : Uwa := { einlage := 20000, eingezahlt := 20000 }

/-- Teil 2: Idas Anteil ist in Ordnung (mindestens 1 Cent, voll eingezahlt, deutlich unter 25 % des
    Stammkapitals von 10 200 Euro), die Belehrung kam 21 Tage vorher nachweislich (14 nötig) und der
    Vertrag regelt den Austritt. Sie hat kein Stimmrecht; Schriftform genügt für die Übertragung. Wäre
    die Information erst 10 Tage vorher gekommen, wäre die Beteiligung nicht in Ordnung. -/
theorem ida_unternehmenswert_anteil :
    idasAnteil.ok = true ∧ uwaVolumenOk 20000 1020000 = true ∧
    mitarbeiterBeteiligungOk 21 true true = true ∧ mitarbeiterBeteiligungOk 10 true true = false ∧
    hatStimmrecht .unternehmenswertAnteil = false ∧
    formgerechtFlex .unternehmenswertAnteil .schriftlich = true ∧
    zustimmungUwaNoetig false = false := by
  decide

/-- Teil 3: Die Vertragsänderung braucht drei Viertel der abgegebenen Stimmen (§ 50 Abs 1 GmbHG); jede
    Gesellschafterin hat 500 Stimmen (5 000 Euro, § 39 Abs 2), Ida keine. Mit einer Ja- und einer
    Nein-Stimme scheitert sie, auch eine einfache Mehrheit gäbe es nicht. Stimmen beide mit Ja, ist
    sie angenommen. Die schriftliche Abstimmung in Textform ist zulässig, obwohl nicht alle
    einverstanden sind, weil der Vertrag das vorsieht und alle teilnehmen konnten; ohne die Klausel
    wäre sie unzulässig. -/
theorem beschluss_vertragsaenderung :
    stimmen 500000 = 500 ∧
    angenommen .dreiViertel (stimmen 500000) (stimmen 500000) = false ∧
    angenommen .einfach (stimmen 500000) (stimmen 500000) = false ∧
    angenommen .dreiViertel (stimmen 500000 + stimmen 500000) 0 = true ∧
    schriftlichZulaessigFlex true false true = true ∧
    schriftlichZulaessigFlex false false true = false ∧
    stimmabgabeFormOk true false = true := by
  decide

/-- Die Anteile am Stammkapital von 10 200 Euro in Cent: Nora, Selma, Ida (Idas Anteil ohne Stimme). -/
def eigner : List Eigner := [.person 1 500000, .person 2 500000, .person 3 20000]

/-- Teil 4: Nora (Nr. 1) und Selma (Nr. 2) halten je mehr als 25 % und sind wirtschaftliche
    Eigentümerinnen; Ida (Nr. 3) hält unter 2 % und ist es nicht. Die Meldung ist nach 28 Tagen noch
    rechtzeitig, nach 29 nicht. -/
theorem wirtschaftliche_eigentuemer :
    feststellung 1020000 eigner [] = .eigentuemer [1, 2] ∧
    mehrAlsViertel 20000 1020000 = false ∧
    meldungRechtzeitig 28 = true ∧ meldungRechtzeitig 29 = false := by
  decide

/-- Teil 5 (Variante): Vier Gründerinnen mit je 25 % statt zwei mit je 50 %. Wirtschaftliches Eigentum
    nach Anteilen: niemand (oberste Führungsebene), bei 2 mal 50 % beide. Geschäftsführerinnen: mit
    25 % Lohnsteuer, ASVG, Arbeitslosenversicherung, Abfertigung neu; mit 50 % sonstige selbständige
    Einkünfte und GSVG ohne beides (Annahme für die 50 %: die Beschäftigung weist sonst alle Merkmale eines
    Dienstverhältnisses auf, Wertung `dienstverhaeltnisMerkmale := .ja`; sie ist seit AP 177 eine `Wertung`). -/
theorem variante_vier_mal_25 :
    feststellung 10000 [.person 1 2500, .person 2 2500, .person 3 2500, .person 4 2500] [] =
      .obersteFuehrungsebene ∧
    feststellung 10000 [.person 1 5000, .person 2 5000] [] = .eigentuemer [1, 2] ∧
    GmbHG.GesellschafterGeschaeftsfuehrer.folgen 2500 {} =
      GmbHG.GesellschafterGeschaeftsfuehrer.Folgen.mk .nichtselbstaendigLohnsteuer
        .asvgDienstnehmerin true true ∧
    GmbHG.GesellschafterGeschaeftsfuehrer.folgen 5000 { dienstverhaeltnisMerkmale := .ja } =
      GmbHG.GesellschafterGeschaeftsfuehrer.Folgen.mk .sonstigeSelbstaendig .gsvgZ4 false false := by
  decide

/-- Teil 6 (Variante): Die Grenze bei 25 % genau: 25 % können eine Dreiviertelmehrheit nicht sperren,
    25,01 % können es. Verlangt der Gesellschaftsvertrag für Weisungen eine Dreiviertelmehrheit, ist man
    mit 25,01 % wesentlich beteiligt und hat eine Sperrminorität (GSVG), mit 25 % nicht (ASVG). -/
theorem variante_grenze_25_01 :
    blockiert .dreiViertel 2500 = false ∧ blockiert .dreiViertel 2501 = true ∧
    (GmbHG.GesellschafterGeschaeftsfuehrer.folgen 2500 { weisungsMehrheit := .dreiViertel }).versicherung
      = .asvgDienstnehmerin ∧
    (GmbHG.GesellschafterGeschaeftsfuehrer.folgen 2501 { weisungsMehrheit := .dreiViertel }).versicherung
      = .gsvgZ4 := by
  decide

end AustrianLawLean.Faelle.FlexCo
