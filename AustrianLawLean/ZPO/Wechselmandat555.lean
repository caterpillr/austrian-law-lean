import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Rekursverfahren521
import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Wechselmandatsverfahren: Zahlungsauftrag, Einwendungen und Urteil (§§ 555 bis 559 ZPO)

Das Modul erfasst das Verfahren in Wechselstreitigkeiten mit Zahlungsauftrag: die Voraussetzungen des Begehrens (§ 555), die Erlassung ohne mündliche Verhandlung, die Zahlungsfrist und die Zustellung (§ 556), das Rechtsmittel, die Einwendungen und das Verfahren nach Einwendungen (§ 557), den Ausspruch im erledigenden Urteil (§ 558) und den Ausschluss von Wiedereinsetzung und Wiederaufnahme zum Nachteil des gutgläubigen Rückgriffsberechtigten (§ 559). Der Unterlassungsauftrag nach § 549 verweist sinngemäß auf Teile dieser Bestimmungen (Modul `Unterlassungsauftrag549`). Bausteine: `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` (`Revisionszulaessigkeit502`), `tagesfristEnde` (`Bevollmaechtigte34`) und `rechtzeitigNachFrist` (`Rekursverfahren521`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 555 (`NOR40229295`), § 556 (`NOR40105059`), § 557 (`NOR40105060`), § 558 (`NOR40105061`), § 559 (`NOR40105062`).

Zitate:
* **§ 555 ZPO:**
  * § 555 Abs 1: „Wenn sich die mit der Klage geltend gemachte Forderung auf einen Wechsel gründet, der alle Erfordernisse der Gültigkeit besitzt und gegen dessen Echtheit sich keine Bedenken ergeben, und wenn zugleich mit der Klage außer dem Wechsel auch der Protest und die quittierte Rechnung, soweit diese Urkunden im einzelnen Fall zur Begründung der klägerischen Ansprüche erforderlich sind, in Urschrift vorgelegt werden, kann die klagende Partei begehren, dass der beklagten Partei aufgetragen werde, binnen der Notfrist von vierzehn Tagen bei sonstiger Exekution die Wechselschuld samt den ausgewiesenen Nebenforderungen und den angesprochenen und vom Richter bestimmten Kosten zu bezahlen oder Einwendungen dagegen zu erheben (Zahlungsauftrag).“
  * § 555 Abs 2: „Ist eine Wechselerklärung von einem Machthaber unterschrieben, so kann der Zahlungsauftrag nur erlassen werden, wenn außer den in Abs. 1 bezeichneten Urkunden die Vollmacht des Machtgebers beigebracht wird.“
  * § 555 Abs 3 Satz 1: „Abs. 1 und 2 gelten auch für die Geltendmachung von Rückgriffsansprüchen vor Verfall des Wechsels, wenn die in den Art. 43 und 44 Wechselgesetz weiters hiefür geforderten Voraussetzungen durch glaubwürdige, der Klage in Urschrift beigelegte Urkunden nachgewiesen sind.“
  * § 555 Abs 3 Satz 2: „Zum Nachweis der Eröffnung des Insolvenzverfahrens (der Geschäftsaufsicht) genügt die Vorlage einer der in Art. 44 Abs. 6 des Wechselgesetzes 1955 angeführten Bekanntmachungen.“
* **§ 556 ZPO:**
  * § 556 Abs 1: „Infolge eines in der Klage gestellten Antrags ist der Zahlungsauftrag ohne vorhergehende mündliche Verhandlung und ohne Einvernehmung der beklagten Partei zu erlassen.“
  * § 556 Abs 2: „Ein Zahlungsauftrag ist nicht zu erlassen, wenn die beklagte Partei ihren Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Ausland hat.“
  * § 556 Abs 3 Satz 1: „In dem Zahlungsauftrag ist auszusprechen, dass die beklagte Partei binnen vierzehn Tagen nach Zustellung des Zahlungsauftrags bei sonstiger Exekution die gegen sie geltend gemachten Ansprüche samt den vom Gericht bestimmten Kosten zu befriedigen oder Einwendungen gegen den Zahlungsauftrag zu erheben habe.“
  * § 556 Abs 3 Satz 2: „Diese Frist kann nicht verlängert werden; § 464 Abs. 3 ist jedoch sinngemäß anzuwenden.“
  * § 556 Abs 4: „Der Zahlungsauftrag ist der beklagten Partei nach den für Klagen geltenden Bestimmungen zuzustellen.“
  * § 556 Abs 5: „Kann dem in der Klage gestellten Antrag auf Erlassung eines Zahlungsauftrags nicht stattgegeben werden, so ist, falls sich die Klage zur Bestimmung der Tagsatzung zur mündlichen Verhandlung vor diesem Gericht eignet, nach Vorschrift des Gesetzes vorzugehen; sonst ist die Klage als zur Einleitung des Verfahrens nicht geeignet zurückzuweisen.“
* **§ 557 ZPO:**
  * § 557 Abs 1: „Gegen die Erlassung des Zahlungsauftrags ist ein Rechtsmittel nicht zulässig, doch kann die im Zahlungsauftrag enthaltene Entscheidung über die Kosten mittels Rekurs angefochten werden.“
  * § 557 Abs 2 Satz 1: „Die Einwendungen gegen den Zahlungsauftrag sind innerhalb der im Zahlungsauftrag bezeichneten Frist bei dem Gericht anzubringen, welches den Auftrag erlassen hat.“
  * § 557 Abs 2 Satz 2: „Verspätet angebrachte Einwendungen sind ohne Verhandlung zurückzuweisen.“
  * § 557 Abs 3: „Über rechtzeitig erhobene Einwendungen ist ohne neuerlichen Antrag der klagenden Partei auf tunlichst kurze Zeit eine vorbereitende Tagsatzung anzuberaumen.“
  * § 557 Abs 4: „Die Klage kann ohne Zustimmung der beklagten Partei nur bis zur Erhebung der Einwendungen gegen den Zahlungsauftrag, wenn aber die klagende Partei zugleich auf den Anspruch verzichtet, noch bis zum Schluss der mündlichen Streitverhandlung zurückgenommen werden (§ 237).“
  * § 557 Abs 5: „Auf die Zurücknahme der Einwendungen finden die Vorschriften über die Zurücknahme der Berufung (§ 484) entsprechende Anwendung.“
  * § 557 Abs 6: „Bleibt eine der Parteien nach rechtzeitig erhobenen Einwendungen von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, so ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach § 396 zu fällen.“
* **§ 558 ZPO:**
  * § 558: „In dem das Verfahren erledigenden Urteil ist auszusprechen, ob der gegen die beklagte Partei erlassene Zahlungsauftrag aufrecht erhalten bleibe oder ob und inwiefern derselbe aufgehoben werde.“
* **§ 559 ZPO:**
  * § 559: „In Rechtsstreitigkeiten aus Wechseln findet die Wiedereinsetzung in den vorigen Stand und die Wiederaufnahme des Verfahrens zum Nachteil einer Partei, die in dem Hauptprozess in gutem Glauben gehandelt hat, nicht statt, wenn diese Partei in der Zwischenzeit ihre wechselmäßigen Ansprüche an Dritte durch Ablauf der Zeit ganz oder zum Teile verloren hat oder doch wegen Kürze der noch übrigen Zeit nicht mehr geltend machen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 555 (12 Treffer), § 556 (2 Treffer), § 557 (77 Treffer), § 559 (19 Treffer); § 558 (0 Treffer: Unter dieser Norm ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Sehr alte Rechtssätze (letzte Entscheidung vor 1990) sind in den Einordnungen mit dem Jahr genannt; wo ein Rechtssatz im Modell eine Wirkung hat, steht die Eingabe ‚gilt der Rechtssatz heute noch‘ ohne Voreinstellung (§ 559: RS0044420). Rechtssätze im Wortlaut:
* § 555, OGH **RS0037359** (`ECLI:AT:OGH0002:1979:RS0037359`, 1Ob752/79; 2Ob641/85; 8Ob562/87; 7Ob670/87; 8Ob2328/96b; 8Ob255/00h; 8Ob25/07w; 8Ob117/22x; 2022-09-27): »Ferialsachen sind gemäß § 224 Abs 1 Z 1 ZPO Wechselstreitigkeiten schlechthin, das sind Klagen, womit wechselmäßige Ansprüche geltend gemacht werden, also Klagen wegen Ansprüche aus einem wechselrechtlichen Skripturakt. Solche Ansprüche sind ohne Rücksicht darauf, ob sie im besonderen Wechselmandatverfahren geltend gemacht werden oder nicht, Ferialsachen.« Einordnung: Wechselstreitigkeiten schlechthin sind Ferialsachen nach § 224 Abs 1 Z 1, gleichgültig, ob sie im Mandatsverfahren geltend gemacht werden (Entscheidungen von 1979 bis 2022); Regelung des § 224, nicht modelliert.
* § 555, OGH **RS0039442** (`ECLI:AT:OGH0002:1980:RS0039442`, 1Ob664/80; 2Ob525/81; 7Ob694/86; 8Ob59/89; 8Ob325/99y; 1Ob42/02m; 8Ob113/03f; 8Ob80/08k; 2008-07-10): »Im Wechselprozeß ist es dem Kläger ohne Klagsänderung verwehrt, bei Verneinung des wechselrechtlichen Anspruches diesen auf das Grundgeschäft zu stützen; die bloße Replik auf die nach Wechselrecht zulässigen Einwendungen steht ihm aber zu.« Einordnung: Im Wechselprozess darf der Kläger bei Verneinung des wechselrechtlichen Anspruchs ohne Klagsänderung nicht auf das Grundgeschäft ausweichen (Entscheidungen von 1980 bis 2008); modelliert in `ausspruchUeberZahlungsauftrag558` (Spruch `aufgehobenUndAusGrundgeschaeftVerurteilt`).
* § 555, OGH **RS0102880** (`ECLI:AT:OGH0002:1996:RS0102880`, ZPO § 555; 1996-09-26): »Informationen zu § 555 ZPO Aufgehoben durch § 36 Z 16 KSchG nach Maßgabe des Übergangsrechts § 33 Abs 2 Z 4 KSchG.« Einordnung: Hinweis des Rechtssatzes: »Aufgehoben durch § 36 Z 16 KSchG nach Maßgabe des Übergangsrechts« (einzige Entscheidung 1996); der geltende Text enthält einen § 555 (Fassung `NOR40229295`), ob und in welchem Umfang die frühere Fassung galt, ist nicht geprüft; keine Wirkung im Modell, siehe Spannungen.
* § 555, OGH **RS0043299** (`ECLI:AT:OGH0002:1978:RS0043299`, 7Ob504/78; 1Ob694/78 (1Ob695/78); 2Ob590/79; 1Ob734/82; 1982-11-03): »Anders als im Wechselmandatsprozeß ist im Wechselprozeß (ohne WZA) im Urteil zu prüfen, ob der Wechsel im Sinne des Art 1 WG gültig ist. Auch das Rechtsmittelgericht ist im Rahmen allseitiger rechtlicher Prüfung befugt, diesen Mangel von Amts wegen wahrzunehmen. (einschränkend zu 1 Ob 80/74).« Einordnung: Im Wechselprozess ohne Zahlungsauftrag ist im Urteil zu prüfen, ob der Wechsel gültig ist; auch das Rechtsmittelgericht kann den Mangel von Amts wegen wahrnehmen (Entscheidungen von 1978 bis 1982); betrifft den Wechselprozess ohne Zahlungsauftrag, nicht modelliert.
* § 555, OGH **RS0044723** (`ECLI:AT:OGH0002:1979:RS0044723`, 3Ob618/79; 5Ob642/80; 1980-06-24): »Keine Berücksichtigung der Aufhebung des § 555 ZPO für den Fall der Einwendungsfrist bei Anlaufbeginn vor dem 1.10.1979.« Einordnung: Die Aufhebung des früheren § 555 durch das KSchG ist für die Einwendungsfrist bei Anlaufbeginn vor dem 1. Oktober 1979 nicht zu berücksichtigen (Entscheidungen 1979 und 1980); Übergangsrecht, nicht modelliert.
* § 555, OGH **RS0044713** (`ECLI:AT:OGH0002:1980:RS0044713`, 7Ob570/80; 6Ob599/80; 1980-06-18): »Die Bestimmungen des § 36 Z 16 KSchG (Aufhebung des § 555 ZPO) sind nicht anzuwenden, wenn die Einwendungsfrist noch vor dem 30.09.1979 zu laufen begonnen hat.« Einordnung: Die Aufhebung des § 555 durch § 36 Z 16 KSchG ist nicht anzuwenden, wenn die Einwendungsfrist schon vor dem 30. September 1979 zu laufen begonnen hat (Entscheidungen 1980); Übergangsrecht, nicht modelliert.
* § 555, OGH **RS0044719** (`ECLI:AT:OGH0002:1962:RS0044719`, 4Ob515/62; 1Ob227/70; 6Ob39/74; 6Ob549/76; 6Ob507/77; 3Ob618/79; 1979-12-19): »Die Leistungsfrist von drei Tagen gilt auch für den Kostenersatz des Klägers (wie GlUNF 6397).« Einordnung: Die Leistungsfrist von drei Tagen gilt auch für den Kostenersatz des Klägers (Entscheidungen von 1962 bis 1979); die geltende Frist beträgt 14 Tage, siehe Spannungen.
* § 555, OGH **RS0044726** (`ECLI:AT:OGH0002:1971:RS0044726`, 1Ob152/71; 5Ob286/70; 1Ob41/72; 1Ob128/72; 6Ob629/76; 6Ob608/78; 6Ob769/78; 1979-01-17): »Kostenzuspruch binnen vierzehn Tagen, wenn diese Frist ausdrücklich von der siegreichen Partei begehrt wurde.« Einordnung: Kostenzuspruch binnen vierzehn Tagen, wenn diese Frist ausdrücklich von der siegreichen Partei begehrt wurde (Entscheidungen von 1971 bis 1979); Kostenfrist, nicht modelliert.
* § 555, OGH **RS0041313** (`ECLI:AT:OGH0002:1972:RS0041313`, 5Ob275/71 (5Ob276/71 - 5Ob278/71); 1972-01-25): »Dreitägige Leistungsfrist gemäß § 555 ZPO auch dann, wenn das Verfahren über einen Wechselzahlungsauftrag als Prüfungsprozeß nach §§ 110, 113 KO fortgesetzt wird.« Einordnung: Dreitägige Leistungsfrist auch bei Fortsetzung als Prüfungsprozess nach §§ 110, 113 KO (einzige Entscheidung 1972); die geltende Frist beträgt 14 Tage, siehe Spannungen.
* § 555, OGH **RS0044721** (`ECLI:AT:OGH0002:1961:RS0044721`, 1Ob292/61; 1961-06-28): »Das Gericht kann bei Einklagung eines zu früh fällig gestellten Blankoakzeptes den richtigen Zahlungstag festsetzen.« Einordnung: Das Gericht kann bei Einklagung eines zu früh fällig gestellten Blankoakzepts den richtigen Zahlungstag festsetzen (einzige Entscheidung 1961); Wechselrecht, nicht modelliert.
* § 556, OGH **RS0108378** (`ECLI:AT:OGH0002:1997:RS0108378`, 8Ob86/97y; 1997-08-28): »Durch diese Bestimmung soll der Schutz des gutgläubigen Wechselregreßberechtigten erreicht werden, der nachträglich, also nach Fällung des Erkenntnisses, aber vor Einbringung des Wiedereinsetzungsantrages oder der Wiederaufnahmsklage seine wechselmäßigen Ansprüche an Dritte durch Ablauf der Zeit, zum Beispiel infolge Verjährung des Rückgriffsanspruches gegen Indossatare (Art 70 WG), ganz oder zum Teil verloren hat oder doch nicht mehr geltend machen kann.« Einordnung: Zweck des § 559: Schutz des gutgläubigen Wechselregressberechtigten, der nach Fällung des Erkenntnisses, aber vor Einbringung des Wiedereinsetzungsantrags oder der Wiederaufnahmsklage seine Ansprüche durch Zeitablauf verloren hat (einzige Entscheidung 1997); Auslegung der Voraussetzung in `wiedereinsetzungUndWiederaufnahme559`.
* § 556, OGH **RS0044420** (`ECLI:AT:OGH0002:1960:RS0044420`, 1Ob364/60; 1Ob365/60; 1Ob366/60; 4Ob521/62; 6Ob115/75; 1975-11-27): »Gegen einen Wechselzahlungsauftrag kann keine Wiederaufnahmsklage erhoben werden.« Einordnung: Gegen einen Wechselzahlungsauftrag kann keine Wiederaufnahmsklage erhoben werden (Entscheidungen von 1960 bis 1975); modelliert in `wiederaufnahmsklageGegenZahlungsauftrag559` mit der Eingabe ‚gilt der Rechtssatz heute noch‘, siehe Spannungen.
* § 557, OGH **RS0106423** (`ECLI:AT:OGH0002:1996:RS0106423`, 3Ob2359/96z; 3Ob50/19b; 2019-05-23): »Auch Beschlüsse können ihrem Inhalte nach auf Leistung, Feststellung oder Rechtsgestaltung gerichtet sein. Rechtsgestaltend ist ein Beschluß dann, wenn durch den Richterspruch selbst unmittelbar eine Änderung der Rechtslage durch Begründung, Änderung oder Aufhebung von Rechtsverhältnissen herbeigeführt wird. Weist nach Erhebung von Einwendungen gegen Wechselzahlungsaufträge das Gericht die Klage wegen Streitanhängigkeit zurück, so ist mit der Wirksamkeit des Beschlusses rechtsgestaltend der Wechselzahlungsauftrag als Exekutionstitel weggefallen.« Einordnung: Beschlüsse können auf Leistung, Feststellung oder Rechtsgestaltung gerichtet sein; weist das Gericht die Klage nach Einwendungen wegen Streitanhängigkeit zurück, wirkt der Beschluss rechtsgestaltend (Entscheidungen von 1996 bis 2019); Beschlusswirkungen, nicht modelliert.
* § 557, OGH **RS0004611** (`ECLI:AT:OGH0002:1980:RS0004611`, 3Ob106/80; 3Ob182/93; 3Ob2397/96p; 3Ob251/05s; 3Ob145/09h; 1Ob58/13f; 2013-05-21): »Auf Grund eines noch nicht zugestellten Wechselzahlungsauftrages darf die Exekution zur Sicherstellung nicht bewilligt werden. An dieser Rechtslage hat auch das Konsumentenschutzgesetz nichts geändert.« Einordnung: Auf Grund eines noch nicht zugestellten Wechselzahlungsauftrags darf die Exekution zur Sicherstellung nicht bewilligt werden (Entscheidungen von 1980 bis 2013); modelliert in `sicherstellungsexekutionVorZustellung556`.
* § 557, OGH **RS0016344** (`ECLI:AT:OGH0002:1980:RS0016344`, 1Ob791/79; 6Ob508/86 (6Ob509/86); 8Ob221/01k; 8Ob96/05h; 2006-08-03): »Das Begehren auf Zurückstellung der Vorteile aus einem nichtigen Wechseldiskontvertrag kann nicht im Wechselmandatsverfahren geltend gemacht werden.« Einordnung: Das Begehren auf Zurückstellung der Vorteile aus einem nichtigen Wechseldiskontvertrag kann nicht im Wechselmandatsverfahren geltend gemacht werden (Entscheidungen von 1980 bis 2006); betrifft den Gegenstand des Verfahrens, nicht modelliert.
* § 557, OGH **RS0044698** (`ECLI:AT:OGH0002:1957:RS0044698`, 1Ob56/57; 1Ob734/82; 1Ob766/83; 8Ob77/04p; 2005-09-08): »Vor der Erlassung des Zahlungsauftrages hat das Gericht von Amts wegen alle Umstände zu prüfen, die für die Erlassung des Wechselzahlungsauftrages wesentlich sind. Dazu gehört auch die Prüfung der Gültigkeit des Wechsels. Hat das Gericht aber den Zahlungsauftrag erlassen, so ist es insoferne daran gebunden, als es nicht mehr von Amts wegen den Zahlungsauftrag aus solchen Gründen beheben kann, aus welchen er gar nicht hätte erlassen werden dürfen. Hiezu bedarf es aber der ausdrücklichen Einwendungen der beklagten Partei.« Einordnung: Das Gericht hat vor der Erlassung alle wesentlichen Umstände, auch die Gültigkeit des Wechsels, von Amts wegen zu prüfen; nach Erlassung ist es insoweit gebunden und kann nur auf ausdrückliche Einwendung beheben (Entscheidungen von 1957 bis 2005); modelliert in `zahlungsauftragZuErlassen556` und `behebungVonAmtswegen557`.
* § 557, OGH **RS0044762** (`ECLI:AT:OGH0002:1982:RS0044762`, 1Ob734/82; 1Ob766/83; 3Ob1517/87; 8Ob77/04p; 2005-09-08): »Die Aufhebung der Eventualmaxime im Wechselmandatsverfahren durch § 36 Z 15 KSchG hat nichts daran geändert, dass im Wechselmandatsverfahren der Prozess über die erhobenen Einwendungen abzuführen ist, durch die der Prozessgegenstand umrissen wird. Der Beklagte hat nur ohne die früher durch die Eventualmaxime gegebene zeitliche Beschränkung die Möglichkeit, im einzelnen anzuführen, welche Einwendungen er erhebt, und die Gründe darzulegen, die die Erlassung des Wechselzahlungsauftrages nicht rechtfertigen; diese, aber nur diese Einwendungen sind auf ihre Berechtigung zu prüfen.« Einordnung: Trotz Wegfalls der Eventualmaxime ist der Prozess über die erhobenen Einwendungen abzuführen, die den Prozessgegenstand umreißen (Entscheidungen von 1982 bis 2005); Verfahrensgrundsatz, nicht eigens modelliert.
* § 557, OGH **RS0041071** (`ECLI:AT:OGH0002:1971:RS0041071`, 4Ob514/71; 5Ob184/74 (5Ob185/74); 8Ob595/85; 8Ob77/05i; 2005-09-08): »Anwendung des § 406 ZPO im Wechselprozess. Einen im Zeitpunkt der Urteilsfällung fälligen Anspruch abzuweisen, weil er bei der Erlassung des Wechselzahlungsauftrages noch nicht fällig war, entspräche einem nicht zu rechtfertigenden Formalismus (SZ 19/274).« Einordnung: Anwendung des § 406 im Wechselprozess: Ein im Zeitpunkt der Urteilsfällung fälliger Anspruch ist auch dann nicht abzuweisen, wenn er bei der Erlassung noch nicht fällig war (Entscheidungen von 1971 bis 2005); Fälligkeit, nicht modelliert.
* § 557, OGH **RS0044767** (`ECLI:AT:OGH0002:1994:RS0044767`, 8Ob22/93; 8Ob77/04p; 2005-09-08): »Im "normalen" Wechselprozess, in dem kein Wechselzahlungsauftrag beantragt wurde (§ 557 ZPO), genügt die Vorlage einer Ablichtung des Wechsels nur dann nicht und er ist im Original vorzulegen, wenn die Echtheit des Wechsels bestritten, zB Fälschung oder Verfälschung behauptet, oder die Weitergabe des Wechsels eingewendet wird; wird nur vertragswidrige Ausfüllung des Blankoakzepts eingewendet, ist die Vorlage des Originalwechseln nicht erforderlich.« Einordnung: Im Wechselprozess ohne Zahlungsauftrag genügt eine Ablichtung des Wechsels nicht, wenn Echtheit oder Weitergabe bestritten werden (Entscheidungen von 1994 bis 2005); Beweisvorlage im Wechselprozess ohne Zahlungsauftrag, nicht modelliert.
* § 557, OGH **RS0120268** (`ECLI:AT:OGH0002:2005:RS0120268`, 8Ob77/04p; 2005-09-08): »Der Verlust des bereits vorgelegten Wechsels während des Prozesses hindert die Urteilsfällung dann nicht, wenn weder behauptet noch ersichtlich ist, der Kläger könnte Kraftloserklärung des Wertpapiers nicht erlangen. Der Kläger muss dann die Kraftloserklärung nicht vor Urteilsfällung erwirken, sondern es reicht aus, wenn er den Kraftloserklärungsbeschluss dem Verpflichteten auf dessen Verlangen bei Zahlung durch das Vollstreckungsorgan aushändigen lässt.« Einordnung: Der Verlust des vorgelegten Wechsels während des Prozesses hindert die Urteilsfällung nicht, wenn die Kraftloserklärung erlangt werden kann (einzige Entscheidung 2005); Wechselrecht, nicht modelliert.
* § 557, OGH **RS0120275** (`ECLI:AT:OGH0002:2005:RS0120275`, 8Ob77/05i; 2005-09-08): »Werden Einwendungen erhoben, dann ist nur über sie zu verhandeln, andere als die dort geltend gemachten Fehler können nicht mehr wahrgenommen werden. In der Bestreitung der (Höhe der) Wechselforderung ist nicht auch die Behauptung der mangelnden Fälligkeit erkennbar enthalten.« Einordnung: Werden Einwendungen erhoben, ist nur über sie zu verhandeln; die Bestreitung der Höhe enthält nicht die Behauptung mangelnder Fälligkeit (einzige Entscheidung 2005); im Doc-Kommentar von `behebungVonAmtswegen557` genannt.
* § 557, OGH **RS0039969** (`ECLI:AT:OGH0002:1978:RS0039969`, 7Ob504/78; 3Ob577/80; 8Ob505/83; 7Ob694/86; 1Ob42/02m; 8Ob113/03f; 2003-10-30): »Das Wechselverfahren ist ohne Klagsänderung auf den wechselmäßigen Anspruch beschränkt.« Einordnung: Das Wechselverfahren ist ohne Klagsänderung auf den wechselmäßigen Anspruch beschränkt (Entscheidungen von 1978 bis 2003); Gegenstand des Verfahrens, nicht modelliert.
* § 559, OGH **RS0044685** (`ECLI:AT:OGH0002:1950:RS0044685`, 1Ob477/50; 3Ob622/56 (3Ob623/56); 8Ob209/70; 1Ob791/79; 3Ob600/83; 7Ob694/86; 8Ob16/95; 8Ob221/01k; 8Ob137/24s; 2025-03-28): »Hat das Gericht einen Wechselzahlungsauftrag erlassen, so ist im weiteren Verfahren nur darüber zu entscheiden, ob der Zahlungsauftrag aufrecht erhalten oder aufgehoben wird. Es ist daher nicht möglich, den Zahlungsauftrag zwar aufzuheben, aber den Beklagten zur Bezahlung der Wechselsumme aus dem Grundgeschäft zu verurteilen.« Einordnung: Nach Erlassung eines Wechselzahlungsauftrags ist nur zu entscheiden, ob er aufrechterhalten oder aufgehoben wird; Aufhebung bei gleichzeitiger Verurteilung aus dem Grundgeschäft ist nicht möglich (Entscheidungen von 1950 bis 2025); modelliert in `ausspruchUeberZahlungsauftrag558`, siehe Spannungen.
* § 559, OGH **RS0044695** (`ECLI:AT:OGH0002:1993:RS0044695`, 8Ob21/93; 8Ob16/95; 8Ob2168/96y; 8Ob113/03f; 8Ob80/08k; 2008-07-10): »Die Verbindung von Wechselansprüchen mit anderen nicht im Mandatsverfahren geltend zu machenden Ansprüchen ist im Rahmen einer Wechselmandatsklage unmöglich.« Einordnung: Wechselansprüche können im Mandatsverfahren nicht mit anderen, nicht im Mandatsverfahren geltend zu machenden Ansprüchen verbunden werden (Entscheidungen von 1993 bis 2008); Gegenstand des Verfahrens, nicht modelliert.
* § 559, OGH **RS0039946** (`ECLI:AT:OGH0002:1967:RS0039946`, 6Ob211/67; 5Ob57/75; 1Ob227/75 (1Ob228/75); 6Ob506/78; 5Ob580/82; 7Ob694/86; 8Ob580/88; 1Ob42/02m; 8Ob113/03f; 2003-10-30): »Die Besonderheit des Wechselverfahrens als Urkundenverfahren schließt die Zulässigkeit einer Klagsänderung nicht grundsätzlich aus, es liegt aber im Wesen des Wechselverfahrens, einer Klagsänderung noch engere Grenzen zu ziehen als im allgemeinen Zivilverfahren (EvBl 1936,159; Fasching Kommentar III Bd S 108). Trotz dieser Enge ist die Einschränkung allgemein zulässiger Klägerrechte nur soweit zu vertreten, als durch ihre Ausübung der Beklagte in einem durch die besondere Verfahrensart drohenden nicht zumutbaren prozessualen Nachteil geraten könnte.« Einordnung: Klagsänderung im Wechselverfahren ist nicht grundsätzlich ausgeschlossen, aber enger begrenzt als im allgemeinen Zivilverfahren (Entscheidungen von 1967 bis 2003); Klagsänderung, nicht modelliert.
* § 559, OGH **RS0118230** (`ECLI:AT:OGH0002:2003:RS0118230`, 8Ob113/03f; 2003-10-30): »Dem Kläger, der einen gültigen Wechsel in Händen hat, steht es frei, bloß eine Wechselklage zu erheben, also ein ordentliches Verfahren einzuleiten.« Einordnung: Der Kläger mit gültigem Wechsel kann bloß eine Wechselklage, also ein ordentliches Verfahren, einleiten (einzige Entscheidung 2003); Wahl der Verfahrensart, nicht modelliert.
* § 559, OGH **RS0115453** (`ECLI:AT:OGH0002:2001:RS0115453`, 8Ob264/00g; 2001-07-05): »Die Rückziehung von Einwendungen gegen den Wechselzahlungsauftrag unter gleichzeitiger Einbringung verbesserter Einwendungen innerhalb der Einwendungsfrist ist als Verbesserung zu werten.« Einordnung: Die Rückziehung von Einwendungen unter gleichzeitiger Einbringung verbesserter Einwendungen innerhalb der Frist ist als Verbesserung zu werten (einzige Entscheidung 2001); im Doc-Kommentar von `zuruecknahmeDerEinwendungen557` genannt.
* § 559, OGH **RS0040837** (`ECLI:AT:OGH0002:1931:RS0040837`, 1Ob659/31; 8Ob166/69; 2Ob512/78 (2Ob513/78); 8Ob1017/92; 1992-11-19): »Ein Wechselzahlungsauftrag kann mit Teilurteil aufrechterhalten werden.« Einordnung: Ein Wechselzahlungsauftrag kann mit Teilurteil aufrechterhalten werden (Entscheidungen von 1931 bis 1992); modelliert in `ausspruchUeberZahlungsauftrag558` (Spruch `teilweiseAufgehoben`).
* § 559, OGH **RS0044706** (`ECLI:AT:OGH0002:1962:RS0044706`, 4Ob527/62; 6Ob211/67; 8Ob166/69; 7Ob747/78; 5Ob504/82 (5Ob505/82); 7Ob625/85; 1Ob695/87; 1987-12-09): »Ein Wechselzahlungsauftrag kann auch mit Einschränkungen und Änderungen aufrecht erhalten werden.« Einordnung: Ein Wechselzahlungsauftrag kann auch mit Einschränkungen und Änderungen aufrechterhalten werden (Entscheidungen von 1962 bis 1987); modelliert in `ausspruchUeberZahlungsauftrag558` (Spruch `teilweiseAufgehoben`).

## Spannungen

### Leistungsfrist nach dem Zahlungsauftrag: drei Tage oder vierzehn Tage?
**Art:** Höchstgericht

**Wortlaut:** § 556 Abs 3 Satz 1 ZPO: „In dem Zahlungsauftrag ist auszusprechen, dass die beklagte Partei binnen vierzehn Tagen nach Zustellung des Zahlungsauftrags bei sonstiger Exekution die gegen sie geltend gemachten Ansprüche samt den vom Gericht bestimmten Kosten zu befriedigen oder Einwendungen gegen den Zahlungsauftrag zu erheben habe.“ (`NOR40105059`).

**Rechtsprechung:** OGH RS0044719, Entscheidungen von 1962 bis 1979: »Die Leistungsfrist von drei Tagen gilt auch für den Kostenersatz des Klägers (wie GlUNF 6397).« OGH RS0041313, eine Entscheidung von 1972: »Dreitägige Leistungsfrist gemäß § 555 ZPO auch dann, wenn das Verfahren über einen Wechselzahlungsauftrag als Prüfungsprozeß nach §§ 110, 113 KO fortgesetzt wird.«

**Modell:** Die Rechtssätze stützen sich auf Entscheidungen aus den Jahren 1962 bis 1979 und nennen eine dreitägige Leistungsfrist; der geltende Text nennt vierzehn Tage. Belegt ist nur das Auseinandergehen von Rechtssatz und geltendem Wortlaut; dass es auf einer früheren Fassung des Paragraphen beruht, ist eine Vermutung (die Fassungsgeschichte wurde nicht geprüft), deshalb steht hier nicht ‚Novelle‘. Das Modell folgt dem geltenden Wortlaut (`zahlungsfristEnde556`, Satz `frist556_beispiele`), die Rechtssätze haben keine Wirkung im Modell. OGH RS0102880 verweist ebenfalls auf die Aufhebung des früheren § 555 durch § 36 Z 16 KSchG; der geltende § 555 trägt die Nummer `NOR40229295`.

### Wiederaufnahmsklage gegen den Wechselzahlungsauftrag
**Art:** Einschränkung

**Wortlaut:** § 559 ZPO: „In Rechtsstreitigkeiten aus Wechseln findet die Wiedereinsetzung in den vorigen Stand und die Wiederaufnahme des Verfahrens zum Nachteil einer Partei, die in dem Hauptprozess in gutem Glauben gehandelt hat, nicht statt, wenn diese Partei in der Zwischenzeit ihre wechselmäßigen Ansprüche an Dritte durch Ablauf der Zeit ganz oder zum Teile verloren hat oder doch wegen Kürze der noch übrigen Zeit nicht mehr geltend machen kann.“ (`NOR40105062`).

**Rechtsprechung:** OGH RS0044420, Entscheidungen von 1960 bis 1975: »Gegen einen Wechselzahlungsauftrag kann keine Wiederaufnahmsklage erhoben werden.«

**Modell:** Der Rechtssatz schließt die Wiederaufnahmsklage gegen einen Zahlungsauftrag ganz aus, der Wortlaut des § 559 nur unter den dort genannten Voraussetzungen. Der Rechtssatz stammt aus 1975; ob er heute gilt, ist nicht geprüft. `wiederaufnahmsklageGegenZahlungsauftrag559` führt die Geltung als Eingabe ‚gilt der Rechtssatz heute noch‘ ohne Voreinstellung; der Satz `urteil558_559_beispiele` zeigt die Wirkung.

### Aufhebung des Zahlungsauftrags bei Verurteilung aus dem Grundgeschäft
**Art:** Ergänzung

**Wortlaut:** § 558 ZPO: „In dem das Verfahren erledigenden Urteil ist auszusprechen, ob der gegen die beklagte Partei erlassene Zahlungsauftrag aufrecht erhalten bleibe oder ob und inwiefern derselbe aufgehoben werde.“ (`NOR40105061`).

**Rechtsprechung:** OGH RS0044685, Entscheidungen von 1950 bis 2025: »Hat das Gericht einen Wechselzahlungsauftrag erlassen, so ist im weiteren Verfahren nur darüber zu entscheiden, ob der Zahlungsauftrag aufrecht erhalten oder aufgehoben wird. Es ist daher nicht möglich, den Zahlungsauftrag zwar aufzuheben, aber den Beklagten zur Bezahlung der Wechselsumme aus dem Grundgeschäft zu verurteilen.«

**Modell:** Der Wortlaut nennt als Möglichkeiten Aufrechterhaltung und (teilweise) Aufhebung; die Rechtsprechung schließt die Aufhebung bei gleichzeitiger Verurteilung zur Zahlung aus dem Grundgeschäft aus. `ausspruchUeberZahlungsauftrag558` rechnet diesen Spruch als `ausgeschlossen`; der Satz `urteil558_559_beispiele` zeigt es.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zahlungsauftrag nicht zu erlassen‘ bei Auslandssitz (§ 556 Abs 2):** Der Text sagt, dass der Auftrag nicht zu erlassen ist; ob dann nach Abs 5 vorzugehen ist, sagt er nicht (das Modell lässt die Folge in `folgeBeiNichtErlassung556` zu).
* **‚Sinngemäß‘ (§ 556 Abs 3 Satz 2):** Die Frist kann nicht verlängert werden, § 464 Abs 3 ist sinngemäß anzuwenden; das Modell rechnet die Rechtzeitigkeit nach `rechtzeitigNachFrist` und lässt eine Verlängerung unerheblich (`verlaengerung556_unerheblich`).


## Befunde

Das Modul `Wechselmandat555` bildet §§ 555 bis 559 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Voraussetzungen und Erlassung (`begehren555_beispiele`, `erlassung556_beispiele`):** Das Begehren auf Zahlungsauftrag besteht nur bei gültigem, echtem Wechsel mit Urkunden in Urschrift; bei Unterschrift eines Machthabers ist die Vollmacht notwendige Bedingung; bei Auslandssitz ist der Auftrag nicht zu erlassen.
* **Frist (`frist556_beispiele`, `verlaengerung556_unerheblich`):** Die Zahlungsfrist von 14 Tagen rechnet nach `tagesfristEnde`; eine gewährte Verlängerung ändert nichts.
* **Rechtsmittel, Einwendungen und Verfahren (`rechtsmittel557_beispiele`, `verfahren557_beispiele`):** Gegen die Erlassung ist kein Rechtsmittel zulässig (nur Rekurs gegen die Kosten); verspätete Einwendungen werden zurückgewiesen; die Zurücknahme der Klage ohne Zustimmung ist zeitlich begrenzt.
* **Urteil und Wiederaufnahme (`urteil558_559_beispiele`):** Der Spruch aus dem Grundgeschäft bei Aufhebung ist `ausgeschlossen`; Wiedereinsetzung und Wiederaufnahme sind bei verlorenem Anspruch des Gutgläubigen `ausgeschlossen`.


**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). „Nur“ (§ 555 Abs 2) und „bis“ (§ 557 Abs 4) sind notwendige Bedingungen; „wenn“ ist hinreichend.
* Die Voraussetzungen sind Wertungen ohne Voreinstellung; die Zahlungsfrist (§ 556 Abs 3) rechnet über `Fristkalender` und `tagesfristEnde`, die Frist der Einwendungen (`einwendungsfristEnde556`) ebenso, aber mit dem Neubeginn am 1. Mai 2020 (§ 1 1. COVID-19-JuBG), die Rechtzeitigkeit der Einwendungen über `rechtzeitigNachFrist` (§ 464 Abs 3 sinngemäß). Die Frist der Einwendungen ist keine Notfrist in einem Rechtsmittelverfahren; eine Hemmung nach § 222 Abs 1 rechnet sie nicht (`Rechtsmittelverfahren.anderes`; hätte sie eine, schlösse § 222 Abs 2 Satz 2 Z 1 für Wechselstreitigkeiten die Hemmung ohnehin aus, die Lage ist deshalb `wechselstreitigkeit`). Das Beispiel mit Fristende am Weihnachtstag in `frist556_beispiele` zeigt, dass der Zeitraum 24. Dezember bis 6. Jänner die Frist nicht verlängert.
* RS0044420 stützt sich auf Entscheidungen von 1960 bis 1975; ihre Geltung ist als Eingabe `rechtssatzGiltHeute` geführt.
* Die dreitägige Leistungsfrist in OGH RS0044719 und RS0041313 stützt sich auf Entscheidungen von 1962 bis 1979; ob die Frist damals anders geregelt war, ist nicht geprüft (siehe Spannungen).


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 61 Mutanten, 53 gültig, 51 getötet, 2 überlebt, 8 ungültig. Beide Überlebenden sind gleichwertig: Operandentausch in der kommutativen `Wertung.und` (`begehrenZahlungsauftrag555`) und in den Summanden von `tagesfristEnde` (`zahlungsfristEnde556`).

**Nachlauf nach dem Review (19. Dezember 2026, Befund 2, `tools/mutiere.py` mit `--def zahlungsauftragZuErlassen556 --def erlassungBeiAuslandssitz556`, Verzeichnis `~/scratch/mut/z15-fix/`):** 7 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 2 ungültig; dazu 2 Handmutanten (Auslandssitz `false` statt `true`, Bedingung negiert), beide getötet (Sätze `erlassung556_beispiele`, `erlassung556_auslandssitz`).

Satz ohne brechenden Mutanten: `verlaengerung556_unerheblich` (`rfl`-Satz zur Unerheblichkeit der gewährten Verlängerung). Definitionen ohne gültigen Werkzeug-Mutanten (`rechtsmittelGegenZahlungsauftrag557`, `zurueckweisungVerspaeteterEinwendungen557`, `vorbereitendeTagsatzung557`, `ausspruchUeberZahlungsauftrag558`): 14 Handmutanten, alle gültig und getötet.

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def einwendungenRechtzeitig556`, `-j 2`):** 5 Mutanten, 3 gültig, 2 getötet, 1 überlebt, 2 ungültig. Der Überlebende setzt in der Lage `⟨.wechselstreitigkeit, false⟩` das Merkmal ‚Versäumungs- oder Anerkenntnisurteil‘ auf `true`; das ist gleichwertig, weil das Verfahren `Rechtsmittelverfahren.anderes` die Lage nicht liest (keine Hemmung nach § 222 Abs 1).

## Nicht modelliert

Nicht abgebildet sind die Ferialsachen (RS0037359), der Wechselprozess ohne Zahlungsauftrag (RS0043299, RS0044767, RS0120268), das Wechselrecht selbst (RS0044721), die Klagsänderung (RS0039946, RS0118230), der Gegenstand des Verfahrens (RS0016344, RS0044695, RS0039969), das Übergangsrecht der Aufhebung des früheren § 555 (RS0044723, RS0044713) und die Kostenfrist (RS0044726).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 555 bis 559 ZPO, OGH RS0044420, RS0004611, RS0044698, RS0120275, RS0044685, RS0115453, RS0040837, RS0044706 | `begehren555_beispiele`, `erlassung556_beispiele`, `erlassung556_auslandssitz`, `frist556_beispiele`, `verlaengerung556_unerheblich`, `rechtsmittel557_beispiele`, `verfahren557_beispiele`, `urteil558_559_beispiele`

namespace AustrianLawLean.ZPO.Wechselmandat555

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn notwendigeBedingung folgeWenn)
open AustrianLawLean.ZPO.Rekursverfahren521 (rechtzeitigNachFrist)
open AustrianLawLean.ZPO.Fristberechnung125 (Notfristlage)

/-! ## Voraussetzungen des Zahlungsauftrags (§ 555) -/

/-- Die Voraussetzungen des Antrags auf Zahlungsauftrag nach § 555 Abs 1, je als Wertung ohne Voreinstellung. -/
structure Wechselklage555 where
  /-- Die geltend gemachte Forderung gründet sich auf einen Wechsel. -/
  forderungGruendetSichAufWechsel : Wertung
  /-- Der Wechsel besitzt alle Erfordernisse der Gültigkeit. -/
  wechselGueltig : Wertung
  /-- Gegen die Echtheit des Wechsels ergeben sich keine Bedenken. -/
  echtheitOhneBedenken : Wertung
  /-- Wechsel, Protest und quittierte Rechnung (soweit zur Begründung erforderlich) werden zugleich mit der Klage in Urschrift vorgelegt. -/
  urkundenInUrschriftVorgelegt : Wertung

/-- **§ 555 Abs 1:** Gründet sich die Forderung auf einen gültigen, echten Wechsel und werden zugleich mit der Klage der Wechsel, der Protest und die quittierte Rechnung (soweit erforderlich) in Urschrift vorgelegt, kann die klagende Partei begehren, dass der beklagten Partei aufgetragen werde, binnen der Notfrist von vierzehn Tagen bei sonstiger Exekution zu zahlen oder Einwendungen zu erheben (Zahlungsauftrag): `besteht` (das Begehren ist zulässig), wenn alle vier Voraussetzungen `ja` sind; ‚nicht geregelt‘, wenn eine fehlt (daraus folgt nichts über das Begehren; bei ungültigem Wechsel bleibt das ordentliche Wechselverfahren); `offen`, wenn eine offen ist und keine fehlt. Dass die Rechnung nur ‚soweit erforderlich‘ vorzulegen ist, steckt in der Eingabe `urkundenInUrschriftVorgelegt`.
    * @key p555/abs1 -/
def begehrenZahlungsauftrag555 (w : Wechselklage555) : Ausgang :=
  folgeWenn
    (Wertung.und w.forderungGruendetSichAufWechsel
      (Wertung.und w.wechselGueltig (Wertung.und w.echtheitOhneBedenken w.urkundenInUrschriftVorgelegt)))

/-- **§ 555 Abs 2:** Ist eine Wechselerklärung von einem Machthaber unterschrieben, kann der Zahlungsauftrag nur erlassen werden, wenn außer den in Abs 1 bezeichneten Urkunden die Vollmacht des Machtgebers beigebracht wird: Ist die Wechselerklärung von einem Machthaber unterschrieben, ist die Beibringung der Vollmacht notwendige Bedingung (fehlt sie, `ausgeschlossen`; ist sie beigebracht, ‚nicht geregelt‘: daraus allein folgt die Erlassung nicht); sonst ‚nicht geregelt‘.
    * @key p555/abs2 -/
def vollmachtBeiMachthaber555 (vonMachthaberUnterschrieben : Bool) (vollmachtBeigebracht : Wertung) : Ausgang :=
  if vonMachthaberUnterschrieben then notwendigeBedingung vollmachtBeigebracht else .nichtGeregelt

/-- **§ 555 Abs 3 Satz 1:** Abs 1 und 2 gelten auch für die Geltendmachung von Rückgriffsansprüchen vor Verfall des Wechsels, wenn die in Art. 43 und 44 Wechselgesetz weiters dafür geforderten Voraussetzungen durch glaubwürdige, der Klage in Urschrift beigelegte Urkunden nachgewiesen sind: `besteht` (die Absätze 1 und 2 gelten), wenn der Rückgriff vor Verfall geltend gemacht wird und der Nachweis gelingt (`ja`); ‚nicht geregelt‘ bei fehlendem Nachweis oder anderem Rückgriff; `offen` bei offenem Nachweis.
    * @key p555/abs3/satz1 -/
def rueckgriffVorVerfall555 (rueckgriffVorVerfall : Bool) (voraussetzungenNachArt43und44Nachgewiesen : Wertung) : Ausgang :=
  if rueckgriffVorVerfall then folgeWenn voraussetzungenNachArt43und44Nachgewiesen else .nichtGeregelt

/-- **§ 555 Abs 3 Satz 2:** Zum Nachweis der Eröffnung des Insolvenzverfahrens (der Geschäftsaufsicht) genügt die Vorlage einer der in Art. 44 Abs. 6 des Wechselgesetzes 1955 angeführten Bekanntmachungen: `besteht` (der Nachweis ist erbracht), wenn eine solche Bekanntmachung vorgelegt wird; sonst ‚nicht geregelt‘ (andere Nachweise sind damit nicht ausgeschlossen).
    * @key p555/abs3/satz2 -/
def nachweisDerInsolvenz555 (bekanntmachungNachArt44Abs6Vorgelegt : Bool) : Ausgang :=
  if bekanntmachungNachArt44Abs6Vorgelegt then .besteht else .nichtGeregelt

/-! ## Erlassung des Zahlungsauftrags (§ 556) -/

/-- **§ 556 Abs 2:** Ein Zahlungsauftrag ist nicht zu erlassen, wenn die beklagte Partei ihren Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Ausland hat: `ausgeschlossen` bei Wohnsitz, Aufenthalt oder Sitz im Ausland; sonst ‚nicht geregelt‘.
    * @key p556/abs2 -/
def erlassungBeiAuslandssitz556 (wohnsitzAufenthaltOderSitzImAusland : Bool) : Ausgang :=
  if wohnsitzAufenthaltOderSitzImAusland then .ausgeschlossen else .nichtGeregelt

/-- **§ 556 Abs 1:** Infolge eines in der Klage gestellten Antrags ist der Zahlungsauftrag ohne vorhergehende mündliche Verhandlung und ohne Einvernehmung der beklagten Partei zu erlassen: `besteht` (der Auftrag ist zu erlassen), wenn der Antrag in der Klage gestellt ist, die Voraussetzungen nach § 555 vorliegen (`voraussetzungenNach555 = besteht`) und die beklagte Partei nicht im Ausland sitzt; sonst ‚nicht geregelt‘, wenn der Antrag fehlt oder die Voraussetzungen nicht vorliegen; `offen`, wenn die Voraussetzungen offen sind. Hat die beklagte Partei Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Ausland (Eingabe `wohnsitzAufenthaltOderSitzImAusland`), ist der Zahlungsauftrag nicht zu erlassen (§ 556 Abs 2): `ausgeschlossen`, auch wenn die Voraussetzungen vorliegen oder offen sind (feststehend schlägt offen; `erlassungBeiAuslandssitz556`). Die Prüfung von Amts wegen erstreckt sich auch auf die Gültigkeit des Wechsels (OGH RS0044698), schon erlassene Aufträge kann das Gericht nicht mehr von Amts wegen beheben (siehe `behebungVonAmtswegen557`).
    * @key p556/abs1 -/
def zahlungsauftragZuErlassen556 (antragInDerKlage : Bool) (voraussetzungenNach555 : Ausgang) (wohnsitzAufenthaltOderSitzImAusland : Bool) : Ausgang :=
  if wohnsitzAufenthaltOderSitzImAusland then erlassungBeiAuslandssitz556 true
  else if antragInDerKlage then
    (match voraussetzungenNach555 with
      | .besteht => .besteht
      | .offen => .offen
      | _ => .nichtGeregelt)
  else .nichtGeregelt

/-- **§ 556 Abs 1, Verfahren vor der Erlassung:** Der Zahlungsauftrag ergeht ohne vorhergehende mündliche Verhandlung und ohne Einvernehmung der beklagten Partei: `ausgeschlossen` sind beide vor der Erlassung; sonst ‚nicht geregelt‘.
    * Keine eigene Stelle: Teil von § 556 Abs 1. -/
def verhandlungVorZahlungsauftrag556 (vorDerErlassung : Bool) : Ausgang :=
  if vorDerErlassung then .ausgeschlossen else .nichtGeregelt

/-- **§ 556 Abs 3 Satz 1 (und § 555 Abs 1):** Das Ende der Frist von vierzehn Tagen nach Zustellung des Zahlungsauftrags, binnen der die beklagte Partei zu zahlen oder Einwendungen zu erheben hat (`Bevollmaechtigte34.tagesfristEnde`). Diese Funktion rechnet die Frist zur Zahlung: Leistungsfristen
    unterbricht § 1 Abs 1 1. COVID-19-JuBG nicht. Die Frist für Einwendungen rechnet `einwendungsfristEnde556`.
    * @key p556/abs3/satz1 -/
def zahlungsfristEnde556 (k : Fristkalender) (zustellung : Tag) : Tag :=
  tagesfristEnde k zustellung 14

/-- **§ 556 Abs 3 Satz 1, Einwendungen:** Der letzte Tag, an dem gegen den Zahlungsauftrag Einwendungen erhoben werden können: vierzehn Tage nach der Zustellung. Anders als die Frist zur
    Zahlung (Leistungsfrist, `zahlungsfristEnde556`) ist sie eine verfahrensrechtliche Frist: War sie im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key p556/abs3/satz1 -/
def einwendungsfristEnde556 (k : Fristkalender) (zustellung : Tag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a 14) zustellung

/-- **§ 556 Abs 3 Satz 2:** Diese Frist kann nicht verlängert werden; § 464 Abs 3 ist jedoch sinngemäß anzuwenden: Die Einwendungen sind rechtzeitig, wenn sie vom Zustellungstag an bis einschließlich zum Fristende (nach einem Antrag auf Verfahrenshilfe mit Rechtsanwaltsbeigebung: ab dem später beginnenden Fristlauf) eingebracht werden (`besteht`); später `ausgeschlossen`; vor der Zustellung ‚nicht geregelt‘; hängt der Fristbeginn an einem unentschiedenen Antrag, `offen`. Eine gewährte Verlängerung bleibt wirkungslos (`_verlaengerungGewaehrt`, Satz `verlaengerung556_unerheblich`).
    * @key p556/abs3/satz2 -/
def einwendungenRechtzeitig556 (k : Fristkalender) (zustellung einbringung : Tag) (a : Antrag464) (_verlaengerungGewaehrt : Bool) : Ausgang :=
  rechtzeitigNachFrist k .anderes ⟨.wechselstreitigkeit, false⟩ 14 zustellung einbringung a

/-- **§ 556 Abs 4:** Der Zahlungsauftrag ist der beklagten Partei nach den für Klagen geltenden Bestimmungen zuzustellen: `besteht` (die Zustellung ist geboten), wenn der Zahlungsauftrag erlassen wurde; sonst ‚nicht geregelt‘. Auf Grund eines noch nicht zugestellten Zahlungsauftrags darf eine Exekution zur Sicherstellung nicht bewilligt werden (OGH RS0004611, Entscheidungen von 1980 bis 2013).
    * @key p556/abs4 -/
def zustellungDesZahlungsauftrags556 (zahlungsauftragErlassen : Bool) : Ausgang :=
  if zahlungsauftragErlassen then .besteht else .nichtGeregelt

/-- Eine Exekution zur Sicherstellung auf Grund eines noch nicht zugestellten Wechselzahlungsauftrags darf nicht bewilligt werden (OGH RS0004611, zuletzt 2013, Konsumentenschutzgesetz hat nichts geändert): `ausgeschlossen`, solange der Zahlungsauftrag nicht zugestellt ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 556. -/
def sicherstellungsexekutionVorZustellung556 (zahlungsauftragZugestellt : Bool) : Ausgang :=
  if zahlungsauftragZugestellt then .nichtGeregelt else .ausgeschlossen

/-- Die Folge, wenn dem Antrag auf Zahlungsauftrag nicht stattgegeben werden kann (§ 556 Abs 5): Vorgehen nach dem Gesetz (Bestimmung einer Tagsatzung) oder Zurückweisung der Klage als zur Einleitung des Verfahrens nicht geeignet. -/
inductive Folge556 where
  | tagsatzungBestimmen
  | klageZurueckweisen
  deriving DecidableEq, Repr

/-- **§ 556 Abs 5:** Kann dem Antrag auf Erlassung eines Zahlungsauftrags nicht stattgegeben werden, ist, falls sich die Klage zur Bestimmung der Tagsatzung zur mündlichen Verhandlung vor diesem Gericht eignet, nach Vorschrift des Gesetzes vorzugehen; sonst ist die Klage als zur Einleitung des Verfahrens nicht geeignet zurückzuweisen: Die Folge je nach Eignung der Klage (`ja`: Tagsatzung bestimmen, `nein`: zurückweisen); `none` bei offener Eignung oder wenn dem Antrag stattgegeben werden kann (dann gilt Abs 5 nicht).
    * @key p556/abs5 -/
def folgeBeiNichtErlassung556 (antragKannNichtStattgegebenWerden : Bool) (klageEignetSichFuerTagsatzung : Wertung) : Option Folge556 :=
  if antragKannNichtStattgegebenWerden then
    (match klageEignetSichFuerTagsatzung with
      | .ja => some .tagsatzungBestimmen
      | .nein => some .klageZurueckweisen
      | .offen => none)
  else none

/-! ## Rechtsmittel, Einwendungen und Verfahren nach Einwendungen (§ 557) -/

/-- Die Art des Rechtsmittels gegen den Zahlungsauftrag (§ 557 Abs 1): gegen die Erlassung selbst, der Rekurs gegen die im Zahlungsauftrag enthaltene Kostenentscheidung oder ein anderes Rechtsmittel. -/
inductive Rechtsmittel557 where
  | gegenErlassung
  | rekursGegenKostenentscheidung
  | anderes
  deriving DecidableEq, Repr

/-- **§ 557 Abs 1:** Gegen die Erlassung des Zahlungsauftrags ist ein Rechtsmittel nicht zulässig, doch kann die im Zahlungsauftrag enthaltene Entscheidung über die Kosten mittels Rekurs angefochten werden: `ausgeschlossen` gegen die Erlassung, `besteht` für den Rekurs gegen die Kostenentscheidung; für andere Rechtsmittel ‚nicht geregelt‘.
    * @key p557/abs1 -/
def rechtsmittelGegenZahlungsauftrag557 : Rechtsmittel557 → Ausgang
  | .gegenErlassung => .ausgeschlossen
  | .rekursGegenKostenentscheidung => .besteht
  | .anderes => .nichtGeregelt

/-- **§ 557 Abs 2 Satz 1:** Die Einwendungen gegen den Zahlungsauftrag sind innerhalb der im Zahlungsauftrag bezeichneten Frist bei dem Gericht anzubringen, das den Auftrag erlassen hat: `besteht` (rechtzeitig und richtiges Gericht), `ausgeschlossen`, wenn die Frist versäumt ist oder das Gericht ein anderes ist (‚sind … anzubringen‘ nennt beide Bedingungen); `offen` bei offener Frist.
    * @key p557/abs2/satz1 -/
def einwendungenWirksam557 (fristAusgang : Ausgang) (beimErlassendenGericht : Bool) : Ausgang :=
  if !beimErlassendenGericht then .ausgeschlossen
  else match fristAusgang with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .ausgeschlossen

/-- **§ 557 Abs 2 Satz 2:** Verspätet angebrachte Einwendungen sind ohne Verhandlung zurückzuweisen: `besteht` (Zurückweisung geboten), wenn die Einwendungen feststehend verspätet sind; ‚nicht geregelt‘ bei `nein`; `offen` bei `offen`.
    * @key p557/abs2/satz2 -/
def zurueckweisungVerspaeteterEinwendungen557 (verspaetet : Wertung) : Ausgang :=
  folgeWenn verspaetet

/-- **§ 557 Abs 3:** Über rechtzeitig erhobene Einwendungen ist ohne neuerlichen Antrag der klagenden Partei auf tunlichst kurze Zeit eine vorbereitende Tagsatzung anzuberaumen: `besteht`, wenn die Einwendungen rechtzeitig erhoben sind (`besteht`; ‚nach Antrag‘ ist nicht nötig); ‚nicht geregelt‘ sonst; `offen` bei offener Rechtzeitigkeit.
    * @key p557/abs3 -/
def vorbereitendeTagsatzung557 (einwendungenRechtzeitig : Ausgang) : Ausgang :=
  match einwendungenRechtzeitig with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 557 Abs 4:** Die Klage kann ohne Zustimmung der beklagten Partei nur bis zur Erhebung der Einwendungen gegen den Zahlungsauftrag, wenn aber die klagende Partei zugleich auf den Anspruch verzichtet, noch bis zum Schluss der mündlichen Streitverhandlung zurückgenommen werden (§ 237): `ausgeschlossen` ohne Zustimmung nach der Erhebung der Einwendungen, wenn nicht zugleich auf den Anspruch verzichtet wird, und nach dem Schluss der Verhandlung; sonst ‚nicht geregelt‘ (‚nur‘ nennt notwendige Bedingungen; ob die Zurücknahme zulässig ist, regelt § 237).
    * @key p557/abs4 -/
def zuruecknahmeOhneZustimmung557 (zustimmungDerBeklagten einwendungenErhoben verzichtAufAnspruch verhandlungGeschlossen : Bool) : Ausgang :=
  if zustimmungDerBeklagten then .nichtGeregelt
  else if verhandlungGeschlossen then .ausgeschlossen
  else if einwendungenErhoben && !verzichtAufAnspruch then .ausgeschlossen
  else .nichtGeregelt

/-- **§ 557 Abs 5:** Auf die Zurücknahme der Einwendungen finden die Vorschriften über die Zurücknahme der Berufung (§ 484) entsprechende Anwendung: `besteht` (die Anwendung der Vorschriften), wenn Einwendungen zurückgenommen werden; sonst ‚nicht geregelt‘. Die Rückziehung unter gleichzeitiger Einbringung verbesserter Einwendungen innerhalb der Frist ist als Verbesserung zu werten (OGH RS0115453).
    * @key p557/abs5 -/
def zuruecknahmeDerEinwendungen557 (einwendungenZurueckgenommen : Bool) : Ausgang :=
  if einwendungenZurueckgenommen then .besteht else .nichtGeregelt

/-- **§ 557 Abs 6:** Bleibt eine der Parteien nach rechtzeitig erhobenen Einwendungen von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach § 396 zu fällen: `besteht`, wenn alle Voraussetzungen vorliegen; sonst ‚nicht geregelt‘.
    * @key p557/abs6 -/
def versaeumungsurteil557 (einwendungenRechtzeitig parteiAusgeblieben nochNichtEingelassen antragDerErschienenen : Bool) : Ausgang :=
  if einwendungenRechtzeitig && parteiAusgeblieben && nochNichtEingelassen && antragDerErschienenen then .besteht else .nichtGeregelt

/-- Das Gericht ist nach Erlassung des Zahlungsauftrags insofern gebunden, als es nicht mehr von Amts wegen den Zahlungsauftrag aus Gründen beheben kann, aus denen er gar nicht hätte erlassen werden dürfen; dazu bedarf es der ausdrücklichen Einwendung (OGH RS0044698, Entscheidungen von 1957 bis 2005; RS0120275: Werden Einwendungen erhoben, ist nur über sie zu verhandeln, andere Fehler können nicht mehr wahrgenommen werden): `ausgeschlossen` ist die Behebung von Amts wegen, wenn der Mangel nicht eingewendet wurde; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 557. -/
def behebungVonAmtswegen557 (mangelEingewendet : Bool) : Ausgang :=
  if mangelEingewendet then .nichtGeregelt else .ausgeschlossen

/-! ## Das erledigende Urteil (§ 558) und Rechtsstreitigkeiten aus Wechseln (§ 559) -/

/-- Der Spruch des Urteils über den Zahlungsauftrag: aufrechterhalten, aufgehoben, teilweise aufgehoben (auch mit Einschränkungen und Änderungen, OGH RS0044706, RS0040837) oder aufgehoben, aber der Beklagte aus dem Grundgeschäft verurteilt. -/
inductive Spruch558 where
  | aufrechterhalten
  | aufgehoben
  | teilweiseAufgehoben
  | aufgehobenUndAusGrundgeschaeftVerurteilt
  deriving DecidableEq, Repr

/-- **§ 558:** In dem das Verfahren erledigenden Urteil ist auszusprechen, ob der gegen die beklagte Partei erlassene Zahlungsauftrag aufrecht erhalten bleibe oder ob und inwiefern derselbe aufgehoben werde: `besteht` für den Ausspruch (aufrechterhalten, aufgehoben, teilweise aufgehoben); `ausgeschlossen` ist die Aufhebung des Zahlungsauftrags bei gleichzeitiger Verurteilung zur Zahlung der Wechselsumme aus dem Grundgeschäft (OGH RS0044685, Entscheidungen von 1950 bis 2025).
    * @key p558/t1 -/
def ausspruchUeberZahlungsauftrag558 : Spruch558 → Ausgang
  | .aufrechterhalten => .besteht
  | .aufgehoben => .besteht
  | .teilweiseAufgehoben => .besteht
  | .aufgehobenUndAusGrundgeschaeftVerurteilt => .ausgeschlossen

/-- **§ 559:** In Rechtsstreitigkeiten aus Wechseln findet die Wiedereinsetzung in den vorigen Stand und die Wiederaufnahme des Verfahrens zum Nachteil einer Partei, die im Hauptprozess in gutem Glauben gehandelt hat, nicht statt, wenn diese Partei in der Zwischenzeit ihre wechselmäßigen Ansprüche an Dritte durch Ablauf der Zeit ganz oder zum Teil verloren hat oder wegen Kürze der noch übrigen Zeit nicht mehr geltend machen kann: `ausgeschlossen` (beide Rechtsbehelfe), wenn die Rechtsstreitigkeit aus einem Wechsel stammt, die Partei gutgläubig war und der Verlust (`ja`) eingetreten ist; ‚nicht geregelt‘ sonst; `offen` bei offenem Verlust.
    * @key p559/t1 -/
def wiedereinsetzungUndWiederaufnahme559 (rechtsstreitigkeitAusWechseln parteiGutglaeubig : Bool) (anspruchVerlorenOderNichtMehrGeltendMachbar : Wertung) : Ausgang :=
  if rechtsstreitigkeitAusWechseln && parteiGutglaeubig then ausschlussWenn anspruchVerlorenOderNichtMehrGeltendMachbar else .nichtGeregelt

/-- Gegen einen Wechselzahlungsauftrag kann keine Wiederaufnahmsklage erhoben werden (OGH RS0044420, Entscheidungen von 1960 bis 1975; Geltung heute nicht geprüft, daher Eingabe `rechtssatzGiltHeute` ohne Voreinstellung): `ausgeschlossen` bei `ja`; ‚nicht geregelt‘ bei `nein`; `offen` bei `offen`; für andere Entscheidungen ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 559. -/
def wiederaufnahmsklageGegenZahlungsauftrag559 (entscheidungIstZahlungsauftrag : Bool) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if entscheidungIstZahlungsauftrag then ausschlussWenn rechtssatzGiltHeute else .nichtGeregelt

/-! ## Sätze -/

theorem begehren555_beispiele :
    begehrenZahlungsauftrag555 ⟨.ja, .ja, .ja, .ja⟩ = .besteht ∧
    begehrenZahlungsauftrag555 ⟨.nein, .ja, .ja, .ja⟩ = .nichtGeregelt ∧
    begehrenZahlungsauftrag555 ⟨.ja, .nein, .ja, .ja⟩ = .nichtGeregelt ∧
    begehrenZahlungsauftrag555 ⟨.ja, .ja, .nein, .ja⟩ = .nichtGeregelt ∧
    begehrenZahlungsauftrag555 ⟨.ja, .ja, .ja, .nein⟩ = .nichtGeregelt ∧
    begehrenZahlungsauftrag555 ⟨.ja, .ja, .ja, .offen⟩ = .offen ∧
    vollmachtBeiMachthaber555 true .nein = .ausgeschlossen ∧ vollmachtBeiMachthaber555 true .ja = .nichtGeregelt ∧
    vollmachtBeiMachthaber555 true .offen = .offen ∧ vollmachtBeiMachthaber555 false .nein = .nichtGeregelt ∧
    rueckgriffVorVerfall555 true .ja = .besteht ∧ rueckgriffVorVerfall555 true .nein = .nichtGeregelt ∧
    rueckgriffVorVerfall555 true .offen = .offen ∧ rueckgriffVorVerfall555 false .ja = .nichtGeregelt ∧
    nachweisDerInsolvenz555 true = .besteht ∧ nachweisDerInsolvenz555 false = .nichtGeregelt := by decide

theorem erlassung556_beispiele :
    zahlungsauftragZuErlassen556 true .besteht false = .besteht ∧ zahlungsauftragZuErlassen556 false .besteht false = .nichtGeregelt ∧
    zahlungsauftragZuErlassen556 true .nichtGeregelt false = .nichtGeregelt ∧ zahlungsauftragZuErlassen556 true .offen false = .offen ∧
    zahlungsauftragZuErlassen556 true .ausgeschlossen false = .nichtGeregelt ∧
    zahlungsauftragZuErlassen556 true .besteht true = .ausgeschlossen ∧ zahlungsauftragZuErlassen556 true .offen true = .ausgeschlossen ∧
    zahlungsauftragZuErlassen556 false .besteht true = .ausgeschlossen ∧ zahlungsauftragZuErlassen556 true .nichtGeregelt true = .ausgeschlossen ∧
    verhandlungVorZahlungsauftrag556 true = .ausgeschlossen ∧ verhandlungVorZahlungsauftrag556 false = .nichtGeregelt ∧
    erlassungBeiAuslandssitz556 true = .ausgeschlossen ∧ erlassungBeiAuslandssitz556 false = .nichtGeregelt ∧
    zustellungDesZahlungsauftrags556 true = .besteht ∧ zustellungDesZahlungsauftrags556 false = .nichtGeregelt ∧
    sicherstellungsexekutionVorZustellung556 false = .ausgeschlossen ∧ sicherstellungsexekutionVorZustellung556 true = .nichtGeregelt ∧
    folgeBeiNichtErlassung556 true .ja = some .tagsatzungBestimmen ∧ folgeBeiNichtErlassung556 true .nein = some .klageZurueckweisen ∧
    folgeBeiNichtErlassung556 true .offen = none ∧ folgeBeiNichtErlassung556 false .ja = none := by decide

/-- § 556 Abs 1 und 2: Bei Wohnsitz, Aufenthalt oder Sitz der beklagten Partei im Ausland ist der Zahlungsauftrag nicht zu erlassen, was immer Antrag und Voraussetzungen des § 555 ergeben (feststehend schlägt offen); ohne Auslandssitz entscheiden Antrag und Voraussetzungen. -/
theorem erlassung556_auslandssitz (antrag : Bool) (v : Ausgang) :
    zahlungsauftragZuErlassen556 antrag v true = .ausgeschlossen ∧
    zahlungsauftragZuErlassen556 true .besteht false = .besteht := by
  cases antrag <;> cases v <;> simp [zahlungsauftragZuErlassen556, erlassungBeiAuslandssitz556]

/-- Frist von 14 Tagen: Zustellung am 27. 11. 2026, Ende am Freitag, 11. 12. 2026; Zustellung am 11. 12. 2026: Ende am Freitag, 25. 12. 2026 (ein Feiertag), also Montag, 28. 12. 2026; Einwendungen am Fristende rechtzeitig, am Tag danach nicht, vor der Zustellung nicht geregelt; ein unentschiedener Verfahrenshilfeantrag lässt die Rechtzeitigkeit nach dem Fristende offen. -/
theorem frist556_beispiele :
    zahlungsfristEnde556 kalender2026 (tagNr 2026 11 27) = tagNr 2026 12 11 ∧
    zahlungsfristEnde556 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    einwendungenRechtzeitig556 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 11) .keiner false = .besteht ∧
    einwendungenRechtzeitig556 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 14) .keiner false = .ausgeschlossen ∧
    einwendungenRechtzeitig556 kalender2026 (tagNr 2026 11 27) (tagNr 2026 11 26) .keiner false = .nichtGeregelt ∧
    einwendungenRechtzeitig556 kalender2026 (tagNr 2026 11 27) (tagNr 2026 12 14) (.gestelltUnentschieden (tagNr 2026 12 1)) true = .offen := by decide

/-- Eine gewährte Verlängerung der Frist des § 556 Abs 3 ist wirkungslos. -/
theorem verlaengerung556_unerheblich (k : Fristkalender) (z e : Tag) (a : Antrag464) :
    einwendungenRechtzeitig556 k z e a true = einwendungenRechtzeitig556 k z e a false := rfl

theorem rechtsmittel557_beispiele :
    rechtsmittelGegenZahlungsauftrag557 .gegenErlassung = .ausgeschlossen ∧
    rechtsmittelGegenZahlungsauftrag557 .rekursGegenKostenentscheidung = .besteht ∧
    rechtsmittelGegenZahlungsauftrag557 .anderes = .nichtGeregelt ∧
    einwendungenWirksam557 .besteht true = .besteht ∧ einwendungenWirksam557 .besteht false = .ausgeschlossen ∧
    einwendungenWirksam557 .ausgeschlossen true = .ausgeschlossen ∧ einwendungenWirksam557 .nichtGeregelt true = .ausgeschlossen ∧
    einwendungenWirksam557 .offen true = .offen ∧ einwendungenWirksam557 .offen false = .ausgeschlossen ∧
    zurueckweisungVerspaeteterEinwendungen557 .ja = .besteht ∧ zurueckweisungVerspaeteterEinwendungen557 .nein = .nichtGeregelt ∧
    zurueckweisungVerspaeteterEinwendungen557 .offen = .offen ∧
    vorbereitendeTagsatzung557 .besteht = .besteht ∧ vorbereitendeTagsatzung557 .offen = .offen ∧
    vorbereitendeTagsatzung557 .ausgeschlossen = .nichtGeregelt ∧ vorbereitendeTagsatzung557 .nichtGeregelt = .nichtGeregelt := by decide

theorem verfahren557_beispiele :
    zuruecknahmeOhneZustimmung557 false false false false = .nichtGeregelt ∧
    zuruecknahmeOhneZustimmung557 false true false false = .ausgeschlossen ∧
    zuruecknahmeOhneZustimmung557 false true true false = .nichtGeregelt ∧
    zuruecknahmeOhneZustimmung557 false true true true = .ausgeschlossen ∧
    zuruecknahmeOhneZustimmung557 false false false true = .ausgeschlossen ∧
    zuruecknahmeOhneZustimmung557 true true false true = .nichtGeregelt ∧
    zuruecknahmeDerEinwendungen557 true = .besteht ∧ zuruecknahmeDerEinwendungen557 false = .nichtGeregelt ∧
    versaeumungsurteil557 true true true true = .besteht ∧ versaeumungsurteil557 false true true true = .nichtGeregelt ∧
    versaeumungsurteil557 true false true true = .nichtGeregelt ∧ versaeumungsurteil557 true true false true = .nichtGeregelt ∧
    versaeumungsurteil557 true true true false = .nichtGeregelt ∧
    behebungVonAmtswegen557 false = .ausgeschlossen ∧ behebungVonAmtswegen557 true = .nichtGeregelt := by decide

theorem urteil558_559_beispiele :
    ausspruchUeberZahlungsauftrag558 .aufrechterhalten = .besteht ∧ ausspruchUeberZahlungsauftrag558 .aufgehoben = .besteht ∧
    ausspruchUeberZahlungsauftrag558 .teilweiseAufgehoben = .besteht ∧
    ausspruchUeberZahlungsauftrag558 .aufgehobenUndAusGrundgeschaeftVerurteilt = .ausgeschlossen ∧
    wiedereinsetzungUndWiederaufnahme559 true true .ja = .ausgeschlossen ∧ wiedereinsetzungUndWiederaufnahme559 true true .nein = .nichtGeregelt ∧
    wiedereinsetzungUndWiederaufnahme559 true true .offen = .offen ∧ wiedereinsetzungUndWiederaufnahme559 false true .ja = .nichtGeregelt ∧
    wiedereinsetzungUndWiederaufnahme559 true false .ja = .nichtGeregelt ∧
    wiederaufnahmsklageGegenZahlungsauftrag559 true .ja = .ausgeschlossen ∧ wiederaufnahmsklageGegenZahlungsauftrag559 true .nein = .nichtGeregelt ∧
    wiederaufnahmsklageGegenZahlungsauftrag559 true .offen = .offen ∧ wiederaufnahmsklageGegenZahlungsauftrag559 false .ja = .nichtGeregelt := by decide

/-- **Frühjahr 2020, Einwendungen gegen den Wechselzahlungsauftrag:** Zustellung 6. 3.: 20. 3. (vor dem Inkrafttreten abgelaufen); 7. 3. (Ende wäre 23. 3.) und 30. 4.: 15. 5.; 1. 5.: gewöhnlich 15. 5. -/
theorem einwendungsfrist556_fruehjahr2020 :
    einwendungsfristEnde556 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 6) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    einwendungsfristEnde556 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 7) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    einwendungsfristEnde556 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    einwendungsfristEnde556 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 1) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) := by decide +kernel

/-- Ohne Antrag auf Verfahrenshilfe und ab der Zustellung sind die Einwendungen genau dann rechtzeitig, wenn sie nicht nach dem Fristende einlangen. -/
theorem einwendungenRechtzeitig556_iff_fristende (k : Fristkalender) (z t : Tag) (v : Bool) (h : z ≤ t) :
    einwendungenRechtzeitig556 k z t .keiner v = .besteht ↔ t ≤ einwendungsfristEnde556 k z := by
  unfold einwendungenRechtzeitig556 einwendungsfristEnde556
  rw [ZPO.Rekursverfahren521.rechtzeitigNachFrist_keiner_iff _ _ _ _ _ _ h, ZPO.Fristberechnung125.notfristEndeTag_ohne_hemmung _ _ _ _ _ (by decide)]

end AustrianLawLean.ZPO.Wechselmandat555