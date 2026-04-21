import SwiftUI


struct Inicio: View {
    @State private var irSegundaVista = false
    
    var body: some View {
        NavigationStack{
            
       
        ZStack {
            // Fondo verde
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 150, height: 150)
                .offset(x: -190, y: -400)
            
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 300, height: 300)
                .offset(x: 150, y: 360)
            
            VStack(spacing: 20) {
                
                Spacer()
                
                // Logo
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    
                
                // Título
                Text("MI TUXTLA")
                    .font(.system(size: 45))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    
                // Subtítulo
                Text("Chiapas · México")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.system(size: 22))
                
                Spacer()
                
                // Descripción
                Text("Descubre tu ciudad como nunca antes la habías visto")
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .font(.system(size: 27))
                Spacer()
                
                // Botón principal

                Button("Comenzar a Explorar") {
                    irSegundaVista = true// 👈 aquí navega
                }
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(maxWidth: .maximum(50, 300))
                .padding()
                .background(Color.orange)
                .cornerRadius(15)
                .font(.system(size: 25))
                
                NavigationLink("",destination: ContentView(),isActive: $irSegundaVista)
                    .hidden()
                
                

                // Texto secundario
                Button(action: {
                    print("Crear una cuenta")
                }) {
                    Text("Crear una cuenta")
                        .foregroundColor(.white)
                        .underline()
                        .font(.system(size: 20))
                }
                
                Spacer()
            }
        }
    }
        .tint(.white)
}

}
    

#Preview {
    Inicio()
}


//


struct ContentView: View {
    @State private var irTerceraVista = false
    
    @State private var email = ""
    @State private var password = ""
    
    
    var body: some View {
        
            
        
        ZStack {
            
            // Fondo verde
            Color(red: 0.18, green: 0.45, blue: 0.25)
                .ignoresSafeArea()
            
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 150, height: 150)
                .offset(x: -190, y: -400)
            
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 300, height: 300)
                .offset(x: 150, y: 360)
            
            VStack(spacing: 20) {
                
                // Logo
                Image("logo")
                      
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .cornerRadius(20)
                
                // Título
                Text("MI TUXTLA")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("CHIAPAS · MEXICO")
                    .foregroundColor(.white.opacity(0.8))
                
                // CARD
                VStack(alignment: .leading, spacing: 15) {
                    
                    Text("Bienvenido!!")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Inicia sesión para guardar tus lugares favoritos y rutas personalizadas.")
                        .foregroundColor(.gray)
                    
                    // Email
                    Text("Correo electrónico")
                        .fontWeight(.bold)
                    
                    TextField("Tu@correo.com", text: $email)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    
                    // Password
                    Text("Contraseña")
                        .fontWeight(.bold)
                    
                    HStack {
                        TextField("••••••", text: $password)
                        
                        Image(systemName: "eye.slash")
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                    
                    Text("¿Olvidaste tu contraseña?")
                        .foregroundColor(Color(red: 0.1, green: 0.50, blue: 0.2))
                        .font(.footnote)
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(25)
                .padding(.horizontal, 20)
                
                // Botón
                // 🔥 BOTÓN LOGIN
                Button("INICIAR SESION") {
               // 👈 aquí navega
                    irTerceraVista = true
                }
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding()
                .background(Color(red: 0.1, green: 0.60,
                                  blue: 0.2))
                .cornerRadius(15)
                .padding(.horizontal, 40)
                
                
                Spacer()
                
                NavigationLink("",destination: Principal(),isActive: $irTerceraVista)
                    .hidden()
                
              
            }
        }
    }


}
 
struct Principal: View {
    
    @State private var searchText: String = ""
    @State private var selectedFilter: String = "Todo"
    
    var body: some View {
        VStack(spacing: 0) {
            
            // HEADER
            ZStack {
                
                
                Color(red: 0.18, green: 0.45, blue: 0.25)
                    .ignoresSafeArea()
            
             
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 250, height: 250)
                    .offset(x: 120, y: -80)
                
                Circle()
                    .fill(Color.white.opacity(0.06))
                    .frame(width: 300, height: 300)
                    .offset(x: -150, y: 150)
                
                VStack(alignment: .leading, spacing: 16) {
                    
                    HStack(alignment: .top) {
                        
                        // TEXTOS
                        VStack(alignment: .leading, spacing: 2) {
                            
                            Text("TUXTLA GUTIÉRREZ")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundStyle(.white.opacity(0.8))
                            
                            Text("Descubre")
                                .font(.system(size: 36))
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                            
                            Text("tu ciudad")
                                .font(.system(size: 36))
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                            
                            Text("Guía turística y cultural")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.85))
                        }
                        
                        Spacer()
                        
                        //  LOGO
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 170, height: 170)
                            .offset(y: -15) // subir logo alineado a tuxtla gtz
                    }
                    
                    // BUSCADOR
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.gray)
                        
                        TextField("Buscar lugares, rutas ...", text: $searchText)
                            .font(.subheadline)
                    }
                    .padding()
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(25)
                }
                .padding()
            }
            .frame(height: 300)
            
            //  FILTROS
            HStack(spacing: 10) {
                filterButton("Todo", color: .green)
                filterButton("Museos", color: .yellow)
                filterButton("Miradores", color: .red)
                filterButton("Parques", color: .blue)
            }
            .padding()
            
            Spacer()
        }
    }
    
    // BOTÓN CON CÍRCULO DE COLOR
    func filterButton(_ title: String, color: Color) -> some View {
        HStack(spacing: 6) {
            
            // CIRCULITO
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)
            
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .foregroundStyle(selectedFilter == title ? .white : .black)
        .padding(.horizontal, 8)
        .padding(.vertical, 10)
        .background(
            selectedFilter == title
            ? Color(red: 0.18, green: 0.45, blue: 0.25)
            : Color.white
        )
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black.opacity(0.2), lineWidth: 1)
        )
        .onTapGesture {
            selectedFilter = title
        }
    }
}

