"use client";


import Footer from "@components/global/footer/footer";
import Navbar from "@components/global/navbar/navbar";
import ArtistCard from "@root/components/pages/busca/artist-card";
import EventCard from "@root/components/pages/busca/event-card";
import EspacoCard from "@root/components/pages/busca/espaco-card";
import SearchField from "@components/global/searchbar/input-search";
import { cloneElement, useEffect, useState, type ChangeEvent } from "react";
import FilterField from "@components/global/searchbar/input-filter";
import { listarArtistas } from "../../integrations/connectors/artistas";
import type { artistaDto } from "../../integrations/types/artistaDto";

export default function Page() {
    const [search, setSearch] = useState<string>("");
    const [artistas, setArtistas] = useState<artistaDto[]>([]);
    const nomes =["Vinicius Borgtes", "Lucas Báhguets", "Caue Barbiado", "Vinicius Morrer"];
    const [nomeAleatorio] = useState(
        () => nomes[Math.floor(Math.random() * nomes.length)]);
    const nomesEspaco =["Museu do Olho", "Passeio Público", "Jardim Botânico", "Vinicius Morrer"];
    const [nomeEspacoAleatorio] = useState(
        () => nomes[Math.floor(Math.random() * nomes.length)]);
    
    
    const cards = [
        <ArtistCard nome={nomeAleatorio} tipos={["Musica", "Dança"]} endereco="" key={0} />,
        <EventCard nome="Centralizar div" endereco="Rua HTML - 5" key={67} />,
        <EspacoCard nome={nomeEspacoAleatorio} tipos={["Yuri", "Yaoi"]} endereco="Rua Baraão do Rio Preto - 67" key={69} />,
        ...artistas.map((dado) => (
            <ArtistCard nome={dado.nomeArtistico} endereco="" tipos={dado.generosMusicais} key={dado.id} />
        )),
    ];

    const teste = async () => {
        const resposta = await listarArtistas();
        if (resposta.success) setArtistas(resposta.data);
    };



    useEffect(() => {
        void teste();
    }, []);

    return (
        <main className="bg-surface-inverse">
            <Navbar />
            <div className="mt-20 mb-12 w-11/12 m-auto flex gap-4">
                <SearchField state={search} change={(e: ChangeEvent<HTMLInputElement>) => setSearch(e.target.value)} submit={()=>{}} />
                <FilterField options={["Artistas", "Espaços", "Eventos"]} />
            </div>

            <section className="w-11/12 m-auto grid grid-cols-4 gap-12">
                {
                    Array.from({ length: 50 }, (_, index) => {
                        const cardAleatorio = cards[index % cards.length];
                        const randomNome = nomes[index % nomes.length];
                            if (cardAleatorio.type === ArtistCard) {
                                return cloneElement(cardAleatorio, { 
                                key: index, 
                                nome: randomNome 
                                });
                            }
                            const randomNomeEspaco = nomesEspaco[index % nomesEspaco.length];
                            if (cardAleatorio.type === EspacoCard) {
                                return cloneElement(cardAleatorio, { 
                                key: index, 
                                nome: randomNomeEspaco 
                                });
                            }
                        return cloneElement(cardAleatorio, { key: index });
                    })
                }
            </section>

            <Footer />
        </main>
    )

}
